// NoteEditorController.m
#import "NoteEditorController.h"
#import "NoteDatabaseManager.h"
#ifdef __IPHONE_2_0
#import <QuartzCore/QuartzCore.h>
#endif
// 工具栏高度
#define TOOLBAR_HEIGHT 44.0f
#define TITLE_BAR_HEIGHT 30.0f

@implementation NoteEditorController
@synthesize datePicker, datePickerContainer, datePickerDoneButton;
@synthesize note, contentTextView, keyboardToolbar, completeButton, dateButton, titleLabel, lastUpdateLabel;

#pragma mark - 生命周期

- (id)init {
    if (self = [super init]) {
        // 初始化成员变量
        _keyboardHeight = 0;
        _datePickerVisible = NO;
        _keyboardVisible = NO;
    }
    return self;
}

- (void)dealloc {
    // 移除键盘通知
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [note release];
    [contentTextView release];
    [keyboardToolbar release];
    [completeButton release];
    [dateButton release];
    [titleLabel release];
    [lastUpdateLabel release];
    [datePicker release];
    [datePickerContainer release];
    [datePickerDoneButton release];
    
    [super dealloc];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 设置背景色
    self.view.backgroundColor = [UIColor whiteColor];
    
    // 检查是否是新建笔记
    BOOL isNewNote = (note == nil);
    if (isNewNote) {
        self.note = [[[Note alloc] init] autorelease];
        self.title = @"新建备忘录";
    } else {
        self.title = @"编辑备忘录";
    }
    
    // 在导航栏右侧添加保存按钮
    UIBarButtonItem *saveBarButton = [[UIBarButtonItem alloc] 
                                       initWithTitle:@"保存" 
                                       style:UIBarButtonItemStylePlain 
                                       target:self 
                                       action:@selector(saveAndExit)];
    self.navigationItem.rightBarButtonItem = saveBarButton;
    [saveBarButton release];
    
    // 创建界面
    [self createTitleBar];
    [self createTextView];
    [self createKeyboardToolbar];
    [self createDatePicker];
    
    // 注册键盘通知（使用传统方法）
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillShow:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillHide:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
    
    // 如果是新建笔记，自动弹出键盘
    if (isNewNote) {
        // 延迟一点弹出键盘，确保界面加载完成
        [self performSelector:@selector(showKeyboard) withObject:nil afterDelay:0.1];
    }
}

- (void)showKeyboard {
    [contentTextView becomeFirstResponder];
}

#pragma mark - 界面创建

- (void)createTitleBar {
    // 标题标签（显示自动提取的标题）
    CGRect titleFrame = CGRectMake(10, 5, self.view.frame.size.width - 100, TITLE_BAR_HEIGHT);
    self.titleLabel = [[[UILabel alloc] initWithFrame:titleFrame] autorelease];
    titleLabel.backgroundColor = [UIColor clearColor];
    titleLabel.font = [UIFont boldSystemFontOfSize:16.0f];
    titleLabel.textColor = [UIColor blackColor];
    
    // 从内容中提取标题或使用现有标题
    if (note.title && [note.title length] > 0) {
        titleLabel.text = note.title;
    } else if (note.content && [note.content length] > 0) {
        [self extractTitleFromContent];
    } else {
        titleLabel.text = @"无标题";
    }
    
    [self.view addSubview:titleLabel];
    
    // 最后更新日期标签
    CGRect dateFrame = CGRectMake(self.view.frame.size.width - 160, 5, 150, TITLE_BAR_HEIGHT);
    self.lastUpdateLabel = [[[UILabel alloc] initWithFrame:dateFrame] autorelease];
    lastUpdateLabel.backgroundColor = [UIColor clearColor];
    lastUpdateLabel.font = [UIFont systemFontOfSize:12.0f];
    lastUpdateLabel.textColor = [UIColor grayColor];
    lastUpdateLabel.textAlignment = UITextAlignmentRight; // iOS 3.2使用这个常量
    
    // 格式化显示最后更新日期
    NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm"];
    if (note.updatedAt) {
        lastUpdateLabel.text = [formatter stringFromDate:note.updatedAt];
    } else {
        lastUpdateLabel.text = @"刚刚";
    }
    
    [self.view addSubview:lastUpdateLabel];
}

- (void)createTextView {
    // 计算TextView的frame（在标题栏下方，占据剩余空间）
    CGRect textFrame = CGRectMake(5, TITLE_BAR_HEIGHT + 5, 
                                  self.view.frame.size.width - 10, 
                                  self.view.frame.size.height - TITLE_BAR_HEIGHT - 5);
    
    self.contentTextView = [[[UITextView alloc] initWithFrame:textFrame] autorelease];
    contentTextView.delegate = self;
    contentTextView.font = [UIFont systemFontOfSize:16.0f];
    contentTextView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    // 设置键盘返回键为"换行"（默认就是换行，我们不需要特殊处理）
    // contentTextView.returnKeyType = UIReturnKeyDefault;
    
    // 设置文本内容
    if (note.content) {
        contentTextView.text = note.content;
    }
    
    [self.view addSubview:contentTextView];
}

- (void)createKeyboardToolbar {
    // 创建工具栏（初始位置在屏幕底部）
    CGRect toolbarFrame = CGRectMake(0, self.view.frame.size.height, 
                                     self.view.frame.size.width, TOOLBAR_HEIGHT);
    self.keyboardToolbar = [[[UIView alloc] initWithFrame:toolbarFrame] autorelease];
    keyboardToolbar.autoresizingMask = UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleWidth;
    keyboardToolbar.backgroundColor = [UIColor colorWithRed:0.95 green:0.95 blue:0.95 alpha:1.0];
	keyboardToolbar.layer.borderWidth = 1.0f;
    keyboardToolbar.layer.borderColor = [[UIColor colorWithRed:0.8 green:0.8 blue:0.8 alpha:1.0] CGColor];
    // 完成状态按钮
    self.completeButton = [UIButton buttonWithType:UIButtonTypeCustom];
    completeButton.frame = CGRectMake(10, 7, 80, 30);
    [completeButton setTitle:@"未完成" forState:UIControlStateNormal];
    [completeButton setTitle:@"已完成" forState:UIControlStateSelected];
    [completeButton setTitleColor:[UIColor blueColor] forState:UIControlStateNormal];
    [completeButton setTitleColor:[UIColor greenColor] forState:UIControlStateSelected];
    completeButton.titleLabel.font = [UIFont systemFontOfSize:14.0f];
    
    // iOS 3.2兼容的边框设置
    completeButton.layer.borderWidth = 1.0f;
    completeButton.layer.borderColor = [[UIColor blueColor] CGColor];
    completeButton.layer.cornerRadius = 5.0f;
    // 设置完成按钮状态
    completeButton.selected = (note.completedAt != nil);
    
    [completeButton addTarget:self action:@selector(completeButtonTapped:) 
                     forControlEvents:UIControlEventTouchUpInside];
    [keyboardToolbar addSubview:completeButton];
    
    // 日期设置按钮
    self.dateButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    dateButton.frame = CGRectMake(100, 7, 80, 30);
    [dateButton setTitle:@"设置日期" forState:UIControlStateNormal];
    dateButton.titleLabel.font = [UIFont systemFontOfSize:14.0f];
    [dateButton addTarget:self action:@selector(dateButtonTapped:) 
                 forControlEvents:UIControlEventTouchUpInside];
    [keyboardToolbar addSubview:dateButton];
    
    // 显示当前设置日期的标签
    UILabel *dateInfoLabel = [[[UILabel alloc] initWithFrame:CGRectMake(190, 7, 120, 30)] autorelease];
    dateInfoLabel.backgroundColor = [UIColor clearColor];
    dateInfoLabel.font = [UIFont systemFontOfSize:12.0f];
    dateInfoLabel.textColor = [UIColor darkGrayColor];
    dateInfoLabel.tag = 100; // 用于稍后更新
    
    // 如果有提醒日期，显示它
    if (note.remindAt) {
        NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
        [formatter setDateFormat:@"MM/dd HH:mm"];
        dateInfoLabel.text = [formatter stringFromDate:note.remindAt];
    } else {
        dateInfoLabel.text = @"无提醒";
    }
    
    [keyboardToolbar addSubview:dateInfoLabel];
    
    [self.view addSubview:keyboardToolbar];
}

- (void)createDatePicker {
    // 日期选择器容器（初始在屏幕下方）
    CGRect containerFrame = CGRectMake(0, self.view.frame.size.height, 
                                       self.view.frame.size.width, 260);
    self.datePickerContainer = [[[UIView alloc] initWithFrame:containerFrame] autorelease];
    datePickerContainer.autoresizingMask = UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleWidth;
    datePickerContainer.backgroundColor = [UIColor whiteColor];
    datePickerContainer.layer.borderWidth = 1.0f;
    datePickerContainer.layer.borderColor = [[UIColor grayColor] CGColor];
    // 日期选择器
    CGRect pickerFrame = CGRectMake(0, 44, self.view.frame.size.width, 216);
    self.datePicker = [[[UIDatePicker alloc] initWithFrame:pickerFrame] autorelease];
    datePicker.datePickerMode = UIDatePickerModeDateAndTime;
    datePicker.minimumDate = [NSDate date];
    
    // 设置初始日期
    if (note.remindAt) {
        datePicker.date = note.remindAt;
    } else {
        // 默认设置为1小时后
        NSDate *oneHourLater = [NSDate dateWithTimeIntervalSinceNow:3600];
        datePicker.date = oneHourLater;
    }
    
    [datePickerContainer addSubview:datePicker];
    
    // 完成按钮
    self.datePickerDoneButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    datePickerDoneButton.frame = CGRectMake(self.view.frame.size.width - 70, 7, 60, 30);
    [datePickerDoneButton setTitle:@"完成" forState:UIControlStateNormal];
    [datePickerDoneButton addTarget:self action:@selector(datePickerDoneTapped:) 
                           forControlEvents:UIControlEventTouchUpInside];
    [datePickerContainer addSubview:datePickerDoneButton];
    
    [self.view addSubview:datePickerContainer];
}

#pragma mark - 键盘处理（iOS 3.2兼容版本）

- (void)keyboardWillShow:(NSNotification *)notification {
    // 获取键盘信息（iOS 3.2兼容方式）
    NSDictionary *userInfo = [notification userInfo];
    
    // iOS 3.2没有UIKeyboardFrameEndUserInfoKey，使用兼容API方式
    NSValue *keyboardFrameValue = [userInfo objectForKey:UIKeyboardBoundsUserInfoKey];
    if (!keyboardFrameValue) {
        // 备用方案
        keyboardFrameValue = [userInfo objectForKey:UIKeyboardFrameEndUserInfoKey];
    }
    
    CGRect keyboardFrame = [keyboardFrameValue CGRectValue];
    _keyboardHeight = keyboardFrame.size.height;
    _keyboardVisible = YES;
    
    // 使用传统动画（非Block）
    [UIView beginAnimations:@"keyboardShow" context:NULL];
    [UIView setAnimationDuration:0.3];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    
    CGRect toolbarFrame = keyboardToolbar.frame;
    toolbarFrame.origin.y = self.view.frame.size.height - _keyboardHeight - TOOLBAR_HEIGHT;
    keyboardToolbar.frame = toolbarFrame;
    
    // 调整TextView高度，给工具栏留出空间
    CGRect textFrame = contentTextView.frame;
    textFrame.size.height = self.view.frame.size.height - TITLE_BAR_HEIGHT - 5 - _keyboardHeight - TOOLBAR_HEIGHT;
    contentTextView.frame = textFrame;
    
    [UIView commitAnimations];
}

- (void)keyboardWillHide:(NSNotification *)notification {
    _keyboardVisible = NO;
    _keyboardHeight = 0;
    
    // 使用传统动画（非Block）
    [UIView beginAnimations:@"keyboardHide" context:NULL];
    [UIView setAnimationDuration:0.3];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    
    CGRect toolbarFrame = keyboardToolbar.frame;
    toolbarFrame.origin.y = self.view.frame.size.height;
    keyboardToolbar.frame = toolbarFrame;
    
    // 恢复TextView高度
    CGRect textFrame = contentTextView.frame;
    textFrame.size.height = self.view.frame.size.height - TITLE_BAR_HEIGHT - 5;
    contentTextView.frame = textFrame;
    
    [UIView commitAnimations];
}

#pragma mark - 按钮操作

- (void)completeButtonTapped:(id)sender {
    completeButton.selected = !completeButton.selected;
    
    if (completeButton.selected) {
        note.completedAt = [NSDate date];
    } else {
        note.completedAt = nil;
    }
}

- (void)dateButtonTapped:(id)sender {
    // 如果日期选择器已经显示，则隐藏它
    if (datePickerContainer.frame.origin.y < self.view.frame.size.height) {
        [self hideDatePicker];
    } else {
        [self showDatePicker];
    }
}

- (void)showDatePicker {
    // 先隐藏键盘
    [contentTextView resignFirstResponder];
    
    // 使用传统动画（非Block）
    [UIView beginAnimations:@"showDatePicker" context:NULL];
    [UIView setAnimationDuration:0.3];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    
    CGRect pickerFrame = datePickerContainer.frame;
    pickerFrame.origin.y = self.view.frame.size.height - 260;
    datePickerContainer.frame = pickerFrame;
    
    // 调整TextView高度，给日期选择器留出空间
    CGRect textFrame = contentTextView.frame;
    textFrame.size.height = self.view.frame.size.height - TITLE_BAR_HEIGHT - 5 - 260;
    contentTextView.frame = textFrame;
    
    [UIView commitAnimations];
}

- (void)hideDatePicker {
    // 使用传统动画（非Block）
    [UIView beginAnimations:@"hideDatePicker" context:NULL];
    [UIView setAnimationDuration:0.3];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    
    CGRect pickerFrame = datePickerContainer.frame;
    pickerFrame.origin.y = self.view.frame.size.height;
    datePickerContainer.frame = pickerFrame;
    
    // 恢复TextView高度
    CGRect textFrame = contentTextView.frame;
    textFrame.size.height = self.view.frame.size.height - TITLE_BAR_HEIGHT - 5;
    contentTextView.frame = textFrame;
    
    [UIView commitAnimations];
}

- (void)datePickerDoneTapped:(id)sender {
    // 设置提醒日期
    note.remindAt = datePicker.date;
    
    // 更新键盘工具栏上的日期显示
    UILabel *dateInfoLabel = (UILabel *)[keyboardToolbar viewWithTag:100];
    if (dateInfoLabel) {
        NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
        [formatter setDateFormat:@"MM/dd HH:mm"];
        dateInfoLabel.text = [formatter stringFromDate:note.remindAt];
    }
    
    // 隐藏日期选择器
    [self hideDatePicker];
    
    // 重新显示键盘
    [contentTextView performSelector:@selector(becomeFirstResponder)
						  withObject:nil 
						  afterDelay:0.3];
}

#pragma mark - 标题提取

- (void)extractTitleFromContent {
    NSString *content = contentTextView.text;
    
    if (!content || [content length] == 0) {
        titleLabel.text = @"无标题";
        return;
    }
    
    // 提取第一行作为标题
    NSRange firstNewlineRange = [content rangeOfString:@"\n"];
    NSString *extractedTitle;
    
    if (firstNewlineRange.location != NSNotFound) {
        extractedTitle = [content substringToIndex:firstNewlineRange.location];
    } else {
        // 如果没有换行，使用前20个字符
        if ([content length] > 20) {
            extractedTitle = [content substringToIndex:20];
        } else {
            extractedTitle = content;
        }
    }
    
    // 清理标题（去除首尾空格）
    extractedTitle = [extractedTitle stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    
    // 如果提取的标题为空，使用"无标题"
    if ([extractedTitle length] == 0) {
        extractedTitle = @"无标题";
    }
    
    // 更新标题显示
    titleLabel.text = extractedTitle;
    note.title = extractedTitle;
}

#pragma mark - UITextViewDelegate

- (void)textViewDidChange:(UITextView *)textView {
    // 实时提取标题
    [self extractTitleFromContent];
    
    // 更新最后修改时间
    note.updatedAt = [NSDate date];
    
    // 更新最后更新时间显示
    NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm"];
    lastUpdateLabel.text = [formatter stringFromDate:note.updatedAt];
}

// Return键现在执行换行功能（默认行为）
// 不需要实现shouldChangeTextInRange方法，除非有特殊需求

#pragma mark - 保存功能

- (void)saveAndExit {
    // 隐藏键盘
    [contentTextView resignFirstResponder];
    
    // 确保标题已提取
    [self extractTitleFromContent];
    
    // 确保有标题
    if (!note.title || [note.title length] == 0) {
        note.title = @"无标题";
    }
    
    // 设置内容
    note.content = contentTextView.text;
    
    // 设置更新时间（如果还没设置）
    if (!note.updatedAt) {
        note.updatedAt = [NSDate date];
    }
    
    // 设置创建时间（如果是新建）
    if (note.noteId == 0 && !note.createdAt) {
        note.createdAt = [NSDate date];
    }
    
    // 保存到数据库
    BOOL success;
    if (note.noteId == 0) {
        NSInteger newId = [[NoteDatabaseManager sharedManager] addNote:note];
        success = (newId > 0);
    } else {
        success = [[NoteDatabaseManager sharedManager] updateNote:note];
    }
    
    if (success) {
        [self.navigationController popViewControllerAnimated:YES];
    } else {
        // 显示错误提示（iOS 3.2兼容）
        UIAlertView *alert = [[[UIAlertView alloc] initWithTitle:@"错误" 
                                                        message:@"保存失败" 
                                                       delegate:nil 
                                              cancelButtonTitle:@"确定" 
                                              otherButtonTitles:nil] autorelease];
        [alert show];
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
    // 不再自动保存，用户需要点击导航栏保存按钮
    // 这样可以避免误操作导致内容丢失
}

#pragma mark - 内存警告处理

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    
    // 释放非关键资源
    if (![contentTextView isFirstResponder]) {
        // 如果键盘没在显示，可以清理一些资源
    }
}

@end
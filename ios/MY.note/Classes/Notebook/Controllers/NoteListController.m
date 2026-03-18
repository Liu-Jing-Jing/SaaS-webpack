// NoteListController.m
#import "NoteListController.h"
#import "NoteDatabaseManager.h"
#import "NoteEditorController.h"

@implementation NoteListController

@synthesize tableView, notes, addButton;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.title = @"备忘录";
    
    // 初始化TableView
    CGRect frame = self.view.bounds;
    self.tableView = [[[UITableView alloc] initWithFrame:frame style:UITableViewStylePlain] autorelease];
    tableView.delegate = self;
    tableView.dataSource = self;
    [self.view addSubview:tableView];
    
    // 加载数据
    [self loadNotes];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self loadNotes];
}

- (void)loadNotes {
    self.notes = [[NoteDatabaseManager sharedManager] getAllNotes];
    [tableView reloadData];
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [notes count];
}

- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *CellIdentifier = @"NoteCell";
    
    UITableViewCell *cell = [tv dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle 
                                       reuseIdentifier:CellIdentifier] autorelease];
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    
    Note *note = [notes objectAtIndex:indexPath.row];
    cell.textLabel.text = note.title;
    
    // 显示创建时间
    NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm"];
    cell.detailTextLabel.text = [formatter stringFromDate:note.createdAt];
    
    // 如果已完成，显示灰色
    if (note.completedAt) {
        cell.textLabel.textColor = [UIColor grayColor];
        cell.detailTextLabel.textColor = [UIColor grayColor];
    } else {
        cell.textLabel.textColor = [UIColor blackColor];
        cell.detailTextLabel.textColor = [UIColor darkGrayColor];
    }
    
    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tv deselectRowAtIndexPath:indexPath animated:YES];
    
    Note *note = [notes objectAtIndex:indexPath.row];
    NoteEditorController *editor = [[[NoteEditorController alloc] init] autorelease];
    editor.note = note;
    editor.hidesBottomBarWhenPushed = YES;
    
    [self.navigationController pushViewController:editor animated:YES];
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 60.0f;
}

- (UIView *)tableView:(UITableView *)tv viewForFooterInSection:(NSInteger)section {
    UIView *footerView = [[[UIView alloc] initWithFrame:CGRectMake(0, 0, tv.frame.size.width, 60)] autorelease];
    footerView.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    
    self.addButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    addButton.frame = CGRectMake(20, 10, tv.frame.size.width - 40, 40);
    [addButton setTitle:@"添加新备忘录" forState:UIControlStateNormal];
    [addButton addTarget:self action:@selector(addButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [footerView addSubview:addButton];
    
    return footerView;
}

- (void)addButtonTapped:(id)sender {
    NoteEditorController *editor = [[[NoteEditorController alloc] init] autorelease];
    editor.hidesBottomBarWhenPushed = YES;
    [self.navigationController pushViewController:editor animated:YES];
}

- (BOOL)tableView:(UITableView *)tv canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    return YES;
}

- (void)tableView:(UITableView *)tv commitEditingStyle:(UITableViewCellEditingStyle)editingStyle 
                                    forRowAtIndexPath:(NSIndexPath *)indexPath {
  if (editingStyle == UITableViewCellEditingStyleDelete) {
    Note *note = [notes objectAtIndex:indexPath.row];
    [[NoteDatabaseManager sharedManager] deleteNote:note.noteId];
    
    [notes removeObjectAtIndex:indexPath.row];
    [tv deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] 
              withRowAnimation:UITableViewRowAnimationFade];
  }
}

- (void)dealloc {
  [tableView release];
  [notes release];
  [addButton release];
  [super dealloc];
}

@end
// NoteEditorController.h
#import <UIKit/UIKit.h>

@class Note;

@interface NoteEditorController : UIViewController <UITextViewDelegate> {
    Note *_note;
    UITextView *_contentTextView;
    UIView *_keyboardToolbar;
    UIButton *_completeButton;
    UIButton *_dateButton;
    UILabel *_titleLabel;
    UILabel *_lastUpdateLabel;
    // 日期选择器相关
    UIDatePicker *_datePicker;
    UIView *_datePickerContainer;
    UIButton *_datePickerDoneButton;
    
    // 状态变量
    BOOL _keyboardVisible;
    CGFloat _keyboardHeight;
    BOOL _datePickerVisible;
}

@property (nonatomic, retain) Note *note;
@property (nonatomic, retain) UITextView *contentTextView;
@property (nonatomic, retain) UIView *keyboardToolbar;
@property (nonatomic, retain) UIButton *completeButton;
@property (nonatomic, retain) UIButton *dateButton;
@property (nonatomic, retain) UILabel *titleLabel;
@property (nonatomic, retain) UILabel *lastUpdateLabel;
@property (nonatomic, retain) UIButton *datePickerDoneButton;
@property (nonatomic, retain) UIDatePicker *datePicker;
@property (nonatomic, retain) UIView *datePickerContainer;
// API
- (void)saveAndExit;
- (void)createTitleBar;
- (void)createTextView;
- (void)createDatePicker;
- (void)createKeyboardToolbar;
- (void)extractTitleFromContent;
// 键盘私有方法
- (void)showDatePicker;
- (void)hideDatePicker;
- (void)datePickerDoneTapped:(id)sender;
@end
// NoteListController.h
#import <UIKit/UIKit.h>

@interface NoteListController : UIViewController <UITableViewDelegate, UITableViewDataSource> {
  UITableView *tableView;
  NSMutableArray *notes;
  UIButton *addButton;
}

@property (nonatomic, retain) UITableView *tableView;
@property (nonatomic, retain) NSMutableArray *notes;
@property (nonatomic, retain) UIButton *addButton;

- (void)loadNotes;
- (void)addButtonTapped:(id)sender;

@end
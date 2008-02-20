//
//  FilesBrowserListViewController.h
//  Wikipedia Mobile
//
//  Created for iOS 2.0 compatibility
//

#import <UIKit/UIKit.h>

@interface FilesBrowserListViewController : UITableViewController <UITableViewDelegate, UITableViewDataSource> {
    NSMutableArray *_fileList;
    NSString *_currentPath;
    NSString *_rootPath;
}

@property (nonatomic, retain) NSMutableArray *fileList;
@property (nonatomic, retain) NSString *currentPath;
@property (nonatomic, retain) NSString *rootPath;

- (id)initWithPath:(NSString *)path;
- (void)loadFilesAtPath:(NSString *)path;

@end

//
//  FilesBrowserListViewController.m
//  Wikipedia Mobile
//
//  Created for iOS 2.0 compatibility
//

#import "FilesBrowserListViewController.h"

@implementation FilesBrowserListViewController

@synthesize fileList = _fileList;
@synthesize currentPath = _currentPath;
@synthesize rootPath = _rootPath;

#pragma mark - Lifecycle

- (id)initWithPath:(NSString *)path {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        self.rootPath = path;
        self.currentPath = path;
        self.fileList = [[[NSMutableArray alloc] init] autorelease];
        self.title = @"文件浏览器";
    }
    return self;
}

- (void)dealloc {
    [_fileList release];
    [_currentPath release];
    [_rootPath release];
    [super dealloc];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // iOS 2.0 兼容：设置导航栏按钮
    self.navigationItem.rightBarButtonItem = [[[UIBarButtonItem alloc] 
                                              initWithTitle:@"返回根目录"
                                              style:UIBarButtonItemStylePlain
                                              target:self
                                              action:@selector(returnToRoot)] autorelease];
    
    // 加载文件列表
    [self loadFilesAtPath:self.currentPath];
}

#pragma mark - File Loading

- (void)loadFilesAtPath:(NSString *)path {
    // 释放旧的文件列表
    [_fileList release];
    _fileList = [[NSMutableArray alloc] init];
    self.currentPath = path;
    
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSError *error = nil;
    
    // 检查路径是否存在
    BOOL isDirectory = NO;
    if (![fileManager fileExistsAtPath:path isDirectory:&isDirectory]) {
        NSLog(@"[FilesBrowser] Path does not exist: %@", path);
        [self.tableView reloadData];
        return;
    }
    
    // 如果不是目录，显示错误
    if (!isDirectory) {
        NSLog(@"[FilesBrowser] Path is not a directory: %@", path);
        [self.tableView reloadData];
        return;
    }
    
    // 获取目录内容
    NSArray *contents = [fileManager contentsOfDirectoryAtPath:path error:&error];
    
    if (error) {
        NSLog(@"[FilesBrowser] Error reading directory: %@", [error localizedDescription]);
    } else {
        // 排序：目录在前，文件在后
        NSMutableArray *directories = [[[NSMutableArray alloc] init] autorelease];
        NSMutableArray *files = [[[NSMutableArray alloc] init] autorelease];
        
        for (NSString *filename in contents) {
            NSString *fullPath = [path stringByAppendingPathComponent:filename];
            BOOL isDir = NO;
            [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
            
            if (isDir) {
                [directories addObject:filename];
            } else {
                [files addObject:filename];
            }
        }
        
        // 添加到文件列表（使用字典存储信息）
        for (NSString *dir in directories) {
            NSDictionary *fileInfo = [NSDictionary dictionaryWithObjectsAndKeys:
                                      dir, @"name",
                                      [NSNumber numberWithBool:YES], @"isDirectory",
                                      nil];
            [_fileList addObject:fileInfo];
        }
        
        for (NSString *file in files) {
            NSDictionary *fileInfo = [NSDictionary dictionaryWithObjectsAndKeys:
                                      file, @"name",
                                      [NSNumber numberWithBool:NO], @"isDirectory",
                                      nil];
            [_fileList addObject:fileInfo];
        }
    }
    
    // 更新标题显示当前路径
    NSString *relativePath = [self.rootPath isEqualToString:path] ? @"/" : 
                            [path stringByReplacingOccurrencesOfString:self.rootPath withString:@""];
    self.title = relativePath.length > 0 ? relativePath : @"/";
    
    [self.tableView reloadData];
}

- (void)returnToRoot {
    [self loadFilesAtPath:self.rootPath];
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_fileList count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *CellIdentifier = @"FileCell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault
                                       reuseIdentifier:CellIdentifier] autorelease];
    }
    
    NSDictionary *fileInfo = [_fileList objectAtIndex:indexPath.row];
    NSString *fileName = [fileInfo objectForKey:@"name"];
    BOOL isDirectory = [[fileInfo objectForKey:@"isDirectory"] boolValue];
    
    cell.textLabel.text = fileName;
    
    // 设置图标：目录使用蓝色，文件使用黑色
    if (isDirectory) {
        cell.textLabel.textColor = [UIColor blueColor];
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    } else {
        cell.textLabel.textColor = [UIColor blackColor];
        cell.accessoryType = UITableViewCellAccessoryNone;
    }
    
    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    NSDictionary *fileInfo = [_fileList objectAtIndex:indexPath.row];
    NSString *fileName = [fileInfo objectForKey:@"name"];
    BOOL isDirectory = [[fileInfo objectForKey:@"isDirectory"] boolValue];
    
    NSString *fullPath = [self.currentPath stringByAppendingPathComponent:fileName];
    
    if (isDirectory) {
        // 进入子目录
        FilesBrowserListViewController *subViewController = [[[FilesBrowserListViewController alloc] 
                                                               initWithPath:self.rootPath] autorelease];
        subViewController.currentPath = fullPath;
        [self.navigationController pushViewController:subViewController animated:YES];
    } else {
        // 显示文件信息
        NSFileManager *fileManager = [NSFileManager defaultManager];
        NSDictionary *attributes = [fileManager fileAttributesAtPath:fullPath traverseLink:NO];
        NSNumber *fileSize = [attributes objectForKey:NSFileSize];
        
        NSString *message = [NSString stringWithFormat:@"路径: %@\n大小: %@ 字节", 
                           fullPath, fileSize];
        
        UIAlertView *alert = [[[UIAlertView alloc] initWithTitle:@"文件信息"
                                                         message:message
                                                        delegate:nil
                                               cancelButtonTitle:@"确定"
                                               otherButtonTitles:nil] autorelease];
        [alert show];
    }
}

@end

#import "MYSandboxViewController.h"
#import "RootViewController.h"
#import "HTTPServer.h"
#import "Wikipedia_MobileAppDelegate.h"
#import "FilesBrowserListViewController.h"

@implementation MYSandboxViewController

@synthesize sections = _sections;
@synthesize selectedVersion = _selectedVersion;
@synthesize selectedDocument = _selectedDocument;

#pragma mark - Lifecycle

- (id)initWithStyle:(UITableViewStyle)style {
  self = [super initWithStyle:style];
  if (self) {
      self.title = @"Sandbox";
      // 初始化数组
      _sections = [[NSMutableArray alloc] init];
      
      // 加载文档结构
      [self loadDocumentStructure];
  }
  return self;
}

- (void)dealloc {
  [_sections release];
  [_selectedVersion release];
  [_selectedDocument release];
  [super dealloc];
}

- (void)viewDidLoad {
  [super viewDidLoad];
  
  // 创建导航栏文件浏览器按钮 - 使用search.png图标
  UIImage *browserIcon = [UIImage imageNamed:@"search.png"];
  UIBarButtonItem *browserButton = [[[UIBarButtonItem alloc]
                                      initWithImage:browserIcon
                                      style:UIBarButtonItemStylePlain
                                      target:self
                                      action:@selector(refreshDocumentList)] autorelease];
  self.navigationItem.rightBarButtonItem = browserButton;
}

#pragma mark - Document Loading

- (void)loadDocumentStructureDebug {
  NSAutoreleasePool *pool = [[NSAutoreleasePool alloc] init];
  NSFileManager *fileManager = [NSFileManager defaultManager];
  NSError *error = nil;
  
  // 1. 获取并打印基础路径
  NSString *htmlPath = [[[NSBundle mainBundle] resourcePath] stringByAppendingString:@"/HTML/"];
  NSLog(@"[Debug] Base HTML path: %@", htmlPath);
  if (!htmlPath) {
    NSLog(@"[Error] 'HTML' folder not found in bundle!");
    [pool release];
    return;
  }
  
  // 2. 检查基础路径是否存在且为目录
  BOOL isDir = NO;
  BOOL baseExists = [fileManager fileExistsAtPath:htmlPath isDirectory:&isDir];
  NSLog(@"[Debug] Base path exists: %@, is directory: %@", baseExists?@"YES":@"NO", isDir?@"YES":@"NO");
  
  if (!baseExists || !isDir) {
    [pool release];
    return;
  }
  
  // 3. 尝试使用递归方法列出所有内容
  NSArray *allSubpaths = [fileManager subpathsOfDirectoryAtPath:htmlPath error:&error];
  if (error) {
    NSLog(@"[Error] Getting subpaths: %@", [error localizedDescription]);
  } else {
    NSLog(@"[Debug] All subpaths under HTML: %@", allSubpaths);
  }
  
  // 4. 原来的 contentsOfDirectoryAtPath 逻辑
  NSArray *topLevelContents = [fileManager contentsOfDirectoryAtPath:htmlPath error:&error];
  if (error) {
    NSLog(@"[Error] Getting top-level contents: %@", [error localizedDescription]);
  } else {
    NSLog(@"[Debug] Top-level contents of HTML: %@", topLevelContents);
  }
  [pool release];
}

- (void)loadDocumentStructure {
// 获取HTML文件夹路径
  NSString *htmlPath = [[[NSBundle mainBundle] resourcePath] stringByAppendingString:@"/HTML"];
  
  if (htmlPath) {
    // 1. 创建第一组：Meng-zi | Website
    MYSandboxSection *websiteSection = [[[MYSandboxSection alloc] 
                                        initWithTitle:@"Meng-zi | Website" 
                                        detail:@"Enterprise official website"] autorelease];
    
    // 添加版本项 - 使用显式 alloc/init/autorelease 链
    NSArray *websiteVersions = [NSArray arrayWithObjects:@"public", @"0.1", @"0.2", @"0.3", @"0.4", @"0.5", @"0.6", @"0.7.0", @"0.7.0-RC",  nil];
    
    for (NSString *version in websiteVersions) {
      // 手动构造文件名
      NSString *filename = [NSString stringWithFormat:@"Version %@", version];
      
      MYSandboxItem *item = [[[MYSandboxItem alloc] 
                              initWithFilename:filename 
                              path:@"Docs" 
                              version:version] autorelease];
      [websiteSection addItem:item];
    }
      
    [_sections addObject:websiteSection];
      
    // 2. 创建第二组：Vue | Learning Material
    MYSandboxSection *vueSection = [[[MYSandboxSection alloc] 
                                    initWithTitle:@"Vue | Learning Material" 
                                    detail:@"Vue official documentation"] autorelease];
    
    // VueDOCS版本目录 - 使用 iOS 2.x 兼容的数组创建方式
    NSArray *vueVersions = [NSArray arrayWithObjects:@"0.7.1-Beta2", 
                            @"0.7.1-Beta3",
                            @"0.7.2-Beta1",
                            @"0.7.3-Beta1",
                            @"0.7.3-Beta2",
                            @"0.7.3-Beta3",
                            @"0.7.4-Beta1",
                            @"0.7.5-Beta1",
                            @"0.7.5-Beta3",
                            @"0.7.6-Beta1",
                            @"0.7.6-Beta2",
                            @"0.7.7-Beta1",
                            @"0.8.0-Beta1", 
                            @"0.8.1-Beta1",
                            @"0.8.1-Beta2",
                            @"0.8.1-Beta3",
                            @"0.8.1-Beta4",
                            @"0.8.1-Beta5",
                            @"0.8.1-Beta6",
                            @"0.8.1-Beta7",
                            @"0.8.1-RC",
                            @"0.8.1-GM",
                            @"0.8.2-Beta1",
                            @"0.8.2-Beta2",
                            @"0.8.2-GM",
                            @"0.8.3-Beta1",
                            nil];
      
    for (NSString *version in vueVersions) {
      MYSandboxItem *item = [[MYSandboxItem alloc] 
                              initWithFilename:version
                              path:@"VueDOCS" 
                              version:version];
      
      [item setFullPathWithBasePath:htmlPath];
	  [vueSection addItem:item];
      
      // iOS 2.x 需要显式释放，或使用 autorelease因为上面已经 autorelease，这里不需要再release
      [item release];
    }
      
    [_sections addObject:vueSection];
  }
  
  // 重新加载表格
  [self.tableView reloadData];
}

#pragma mark - HTTP Server

- (void)startHTTPServerWithPath:(NSString *)path {
    NSLog(@"Starting HTTP server with path: %@", path);
    Wikipedia_MobileAppDelegate *delegate = (Wikipedia_MobileAppDelegate *)[[UIApplication sharedApplication] delegate];
    if (delegate.httpServer) {
        // 复用服务器
    }
}

#pragma mark - Actions

- (void)refreshDocumentList {
    // 获取沙盒文档目录路径
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [paths objectAtIndex:0];
    
    // 创建文件浏览器视图控制器
    FilesBrowserListViewController *filesBrowser = [[[FilesBrowserListViewController alloc]
                                                        initWithPath:documentsDirectory] autorelease];
    
    // 推送到导航栈
    [self.navigationController pushViewController:filesBrowser animated:YES];
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [_sections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    MYSandboxSection *sectionObj = [_sections objectAtIndex:section];
    return [sectionObj.items count];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    MYSandboxSection *sectionObj = [_sections objectAtIndex:section];
    return sectionObj.title;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    MYSandboxSection *sectionObj = [_sections objectAtIndex:section];
    return sectionObj.detail;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *CellIdentifier = @"WebCell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle
                                       reuseIdentifier:CellIdentifier] autorelease];
    }
    
    // 获取对应的模型对象
    MYSandboxSection *sectionObj = [_sections objectAtIndex:indexPath.section];
    MYSandboxItem *item = [sectionObj.items objectAtIndex:indexPath.row];
    
    // 配置单元格
    cell.textLabel.text = item.filename;
    cell.detailTextLabel.text = item.version;
    
    // 设置选中状态
    cell.accessoryType = item.selected ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone;
    
    return cell;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // 取消选中状态（仅视觉效果）
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    for (MYSandboxSection *section in _sections) {
        for (MYSandboxItem *item in section.items) {
            if (item.selected) {
                item.selected = false;
            }
        }
    }
    // 获取对应的模型对象
    MYSandboxSection *sectionObj = [_sections objectAtIndex:indexPath.section];
    MYSandboxItem *item = [sectionObj.items objectAtIndex:indexPath.row];
    
    // 切换选中状态
    item.selected = !item.selected;
	
    [tableView reloadData];
    // 显示版本提示
    NSString *message = [NSString stringWithFormat:@"加载 - %@/%@", item.path, item.version];
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"版本信息"
                                                    message:message
                                                   delegate:nil
                                          cancelButtonTitle:nil
                                          otherButtonTitles:@"加载", nil];
    [alert show];
    [alert release];
    
    // 保存到用户偏好设置
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    [prefs setObject:item.path forKey:@"documentName"];
    [prefs setObject:item.version forKey:@"documentVersion"];
    [prefs synchronize];
    
    // 发送通知，通知设置页面重新开启服务器
    // 转为字典调用
    NSDictionary *userInfo = [NSDictionary dictionaryWithObjectsAndKeys:item.path, MYSandboxSelectedPathKey,
                                                                  item.version, MYSandboxSelectedVersionKey,
                                                                  nil];
    // 发送通知
    [[NSNotificationCenter defaultCenter] postNotificationName:MYSandboxDidSelectVersionNotification
                                                        object:self
                                                      userInfo:userInfo];
}

#pragma mark - Utility
// 获取所有选中的文档项
- (NSArray *)selectedItems {
    NSMutableArray *selected = [NSMutableArray array];
    
    for (MYSandboxSection *section in _sections) {
        for (MYSandboxItem *item in section.items) {
            if (item.selected) {
                [selected addObject:item];
            }
        }
    }
    
    return selected;
}

// 根据路径和版本查找文档项
- (MYSandboxItem *)itemWithPath:(NSString *)path version:(NSString *)version {
    for (MYSandboxSection *section in _sections) {
        for (MYSandboxItem *item in section.items) {
            if ([item.path isEqualToString:path] && [item.version isEqualToString:version]) {
                return item;
            }
        }
    }
    return nil;
}

@end
//  MYProfileViewController.m
//  Wikipedia Mobile
//
//  Created by apple on 25-12-7.
//  Copyright 2025 Meng-zi.com. All rights reserved.

#import "MYProfileViewController.h"
#import "Wikipedia_MobileAppDelegate.h"
#import "LanguageSwitcher.h"
#import "RootViewController.h"
#import <arpa/inet.h>
#import <ifaddrs.h>
#import "MYSandboxItem.h"

@implementation MYProfileViewController
@synthesize webServerSwitch = _webServerSwitch;
@synthesize ipAddress = _ipAddress;


- (void)dealloc {
  // 记得移除监听
  [[NSNotificationCenter defaultCenter] removeObserver:self];
  [_webServerSwitch release];
  [_ipAddress release];
  [_sections release];
  [_sectionTitles release];
  [super dealloc];
}

- (void)startWebServer {
  // Implement web server start
  [self startHTTPServerWithMessage:@""];
  NSLog(@"Starting Web Server");
  
  UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Web Server"
                                                  message:@"Web server started on port 16888"
                                                  delegate:nil
                                        cancelButtonTitle:@"OK"
                                        otherButtonTitles:nil];
  [alert show];
  [alert release];
}
// 停止
- (void)stopWebServer {
  // Implement web server stop
  NSLog(@"Stopping Web Server");
  
  UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Web Server"
                                                  message:@"Web server stopped"
                                                  delegate:nil
                                        cancelButtonTitle:@"OK"
                                        otherButtonTitles:nil];
  [alert show];
  [alert release];
  Wikipedia_MobileAppDelegate *delegate = (Wikipedia_MobileAppDelegate *)[[UIApplication sharedApplication] delegate];
  [delegate.httpServer stop];
  // update UI
  if ([_section2 count] > 2) {
    [_section2 removeLastObject];
  }

	NSIndexSet *sectionSet = [NSIndexSet indexSetWithIndex:1];
  [self.tableView reloadSections:sectionSet withRowAnimation:UITableViewRowAnimationFade];
}

#pragma mark -
#pragma mark Notification Methods
- (void)handleVersionSelected:(NSNotification *)notification {
  NSString *version = [notification.userInfo objectForKey:MYSandboxSelectedVersionKey];
  NSString *path = [notification.userInfo objectForKey:MYSandboxSelectedPathKey];
  
  // 处理版本选择，如重启HTTP服务器
  Wikipedia_MobileAppDelegate *delegate = (Wikipedia_MobileAppDelegate *)[[UIApplication sharedApplication] delegate];
  [delegate.httpServer stop];
  // 重新打开
  [self startHTTPServerWithMessage:@""];
  NSLog(@"Starting Web Server");

  UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"请你访问"
                                                  message:[NSString stringWithFormat:@"IP: %@:16888", _ipAddress]
                                                  delegate:nil
                                        cancelButtonTitle:@"OK"
                                        otherButtonTitles:nil];

}

#pragma mark - Utility Methods

- (NSString *)getIPAddress {
	// Simplified IP address detection for iPhone OS 2.0
	
	NSString *address = @""; // 初始化为错误值
	struct ifaddrs *interfaces = NULL; // 定义结构体指针
	struct ifaddrs *temp_addr = NULL; // 临时结构体指针
	int success = 0; // 定义成功标志
	
	// 调用getifaddrs函数获取当前所有网络接口的信息，返回0表示成功
	success = getifaddrs(&interfaces);
	
	if (success == 0) { // 如果成功
		// 遍历所有网络接口
		temp_addr = interfaces;
		while (temp_addr != NULL) {
			// 检查接口是否为IPv4（AF_INET）
			if (temp_addr->ifa_addr->sa_family == AF_INET) {
				// 检查接口名称是否为"en0"，通常代表iPhone的Wi-Fi连接
				if ([[NSString stringWithUTF8String:temp_addr->ifa_name] isEqualToString:@"en0"]) {
					// 将IPv4地址转换为NSString
					address = [NSString stringWithUTF8String:inet_ntoa(((struct sockaddr_in *)temp_addr->ifa_addr)->sin_addr)];
					break; // 找到IP地址后跳出循环
				}
			}
			temp_addr = temp_addr->ifa_next; // 移动到下一个接口
		}
	}
	
	// 释放内存
	freeifaddrs(interfaces);
	
	return address; // 返回IP地址  
}
#pragma mark - Lifecycle

- (id)init {
  self = [super initWithStyle:UITableViewStyleGrouped];
  if (self) {
    _ipAddress = [[self getIPAddress] copy];
    
    // Section structure: each section is an array of dictionaries
    NSDictionary *row1 = [NSDictionary dictionaryWithObjectsAndKeys:
                          @"Photos Note", @"title",
                          @"", @"detail", nil];
    NSDictionary *row2 = [NSDictionary dictionaryWithObjectsAndKeys:
                          @"Change language", @"title",
                          @"", @"detail", nil];
    NSArray *section1 = [NSMutableArray arrayWithObjects:row1, row2, nil];
    
    _row3 = [NSMutableDictionary dictionaryWithObjectsAndKeys:
                          @"IP Address", @"title",
                          _ipAddress, @"detail", nil];
    NSDictionary *row4 = [NSDictionary dictionaryWithObjectsAndKeys:
                          @"Start web server", @"title",
                          @"", @"detail", nil];
    _section2 = [NSMutableArray arrayWithObjects:_row3, row4, nil];
    
    _sections = [[NSArray arrayWithObjects:section1, _section2, nil] retain];
    _sectionTitles = [[NSArray arrayWithObjects:@"General", @"Network", nil] retain];
  }

  // 注册通知监听
  [[NSNotificationCenter defaultCenter] addObserver:self
                                          selector:@selector(handleVersionSelected:)
                                              name:MYSandboxDidSelectVersionNotification
                                            object:nil];
  return self;
}


#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
  return [_sections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
  return [[_sections objectAtIndex:section] count];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
  return [_sectionTitles objectAtIndex:section];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  static NSString *CellIdentifier = @"SettingsCell";
  
  UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
  if (cell == nil) {
      cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 
                                      reuseIdentifier:CellIdentifier] autorelease];
      cell.selectionStyle = UITableViewCellSelectionStyleBlue;
  }
  
  NSDictionary *rowInfo = [[_sections objectAtIndex:indexPath.section] objectAtIndex:indexPath.row];
  cell.textLabel.text = [rowInfo objectForKey:@"title"];
  cell.detailTextLabel.text = [rowInfo objectForKey:@"detail"];
  
  // Configure special cells
  if (indexPath.section == 1 && indexPath.row == 1) {
      // Start web server row
      if (!self.webServerSwitch) {
          self.webServerSwitch = [[[UISwitch alloc] initWithFrame:CGRectZero] autorelease];
          [self.webServerSwitch addTarget:self 
                                  action:@selector(webServerSwitchChanged:) 
                        forControlEvents:UIControlEventValueChanged];
      }
      cell.accessoryView = self.webServerSwitch;
      cell.selectionStyle = UITableViewCellSelectionStyleNone;
  } else {
      cell.accessoryView = nil;
      cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
  }
  
  return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
  [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
  // Handle cell selection
  if (indexPath.section == 0) {
      if (indexPath.row == 0) {
          [self openPhotosBrowser];
      } else if (indexPath.row == 1) {
          [self changeLanguage];
      }
  } else if (indexPath.section == 1 && indexPath.row == 0) {
      [self showIPAddressDetails];
  } else if (indexPath.section == 1 && indexPath.row == 2) {
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *path = [prefs objectForKey:@"documentName"];
    NSString *version = [prefs objectForKey:@"documentVersion"];
    if (!path) {
      path = @"Docs";
    }
    if (!version) {
      version = @"public";
    }
	  // Open HTML
    RootViewController *rootController = [[RootViewController alloc] initWithDocument:path version:version];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:rootController];
    [self presentModalViewController:nav animated:YES];
  }
}

#pragma mark - Actions

- (void)webServerSwitchChanged:(UISwitch *)sender {
    if (sender.on) {
        [self startWebServer];
    } else {
        [self stopWebServer];
    }
}

- (void)openPhotosBrowser {
    // Implement photos browser functionality
    NSLog(@"Opening Photos Browser");
    
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Photos Note"
                                                    message:@"给每张照片添加一段故事~"
                                                   delegate:nil
                                          cancelButtonTitle:@"OK"
                                          otherButtonTitles:nil];
    [alert show];
    [alert release];
}

- (void)changeLanguage {
  // Implement language change functionality
  NSLog(@"Changing Language");
  LanguageSwitcher *swicherController = [[LanguageSwitcher alloc] init];
  [self presentModalViewController:swicherController animated:true];
  [swicherController release];
}

- (void)showIPAddressDetails {
    // Show IP address details
    NSLog(@"Showing IP Address Details");
    
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Refresh IP Address"
                                                    message:[NSString stringWithFormat:@"Current IP: %@", _ipAddress]
                                                   delegate:nil
                                          cancelButtonTitle:@"OK"
                                          otherButtonTitles:nil];
	NSString *ipString = [self getIPAddress];
	_ipAddress = [ipString copy];
	[_row3 setObject:ipString forKey:@"detail"];
	// tableview
	[self.tableView reloadData];
    [alert show];
    [alert release];
}

#pragma mark - Setup
- (void)startHTTPServerWithMessage:(NSString *)msg {
  NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
  NSString *path = [prefs objectForKey:@"documentName"];
  NSString *version = [prefs objectForKey:@"documentVersion"];
  if (!path) {
    path = @"Docs";
  }
  if (!version) {
    version = @"0.1";
  }
  Wikipedia_MobileAppDelegate *delegate = (Wikipedia_MobileAppDelegate *)[[UIApplication sharedApplication] delegate];
  NSString *rootPath = [[[NSBundle mainBundle] resourcePath] stringByAppendingFormat:@"/HTML/%@/%@", path, version];
  NSLog(@"rootPath | %@", rootPath);
  // set document root 初始化加载空的vue文档
  [delegate.httpServer setDocumentRoot:[NSURL fileURLWithPath:rootPath]];
  NSError *error;
  
  if (![delegate.httpServer start:&error]) {
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle: @"服务器启动失败"
                                                    message: error.description
                          
                                                   delegate:nil 
                                          cancelButtonTitle:@"取消"
                                          otherButtonTitles:@"确定", nil];
    [alert show];
  } else {
    // reload tableview
	  
	NSDictionary *new_row = [NSDictionary dictionaryWithObjectsAndKeys:
							[NSString stringWithFormat:@"http://%@:16888", _ipAddress], @"title", @"Web", @"detail", nil];
	if ([_section2 count] > 2) {
	  [_section2 removeLastObject];
	}
	// add new row
	[_section2 addObject:new_row];
	 NSIndexSet *sets = [NSIndexSet indexSetWithIndex:1];
    [self.tableView reloadSections:sets withRowAnimation:UITableViewRowAnimationFade];
  }
  
}

@end
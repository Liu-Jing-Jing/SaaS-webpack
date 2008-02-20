//
//  Wikipedia_MobileAppDelegate.m
//  Wikipedia Mobile
//
//  Created by Mark on 2/3/10.
//  Copyright Meng-zi.com 2010. All rights reserved.
//

#import "Wikipedia_MobileAppDelegate.h"
#import "MyViewController.h"
#import "LanguageSwitcher.h"
#import "HardwareInfoViewController.h"
#import "MYProfileViewController.h"
#import "MYSandboxViewController.h"
#import "NoteDatabaseManager.h"
#import "NoteListController.h"


@implementation Wikipedia_MobileAppDelegate
@synthesize httpServer = _httpServer;
@synthesize window;
@synthesize navigationController;


#pragma -
#pragma - UI
- (void)setupTabbar
{
  tabBarController = [[UITabBarController alloc] init];
  // Create a few view controllers
  NoteListController *notesViewController = [[NoteListController alloc] init];
	UINavigationController *redViewController = [[UINavigationController alloc] initWithRootViewController:notesViewController];
  redViewController.title = @"Note";
  redViewController.tabBarItem.image = [UIImage imageNamed:@"faves.png"];
  redViewController.view.backgroundColor = [UIColor redColor];
  // 创建导航控制器和列表控制器
  MYSandboxViewController *myViewController = [[MYSandboxViewController alloc] initWithStyle:UITableViewStyleGrouped];
  
  // root
  UINavigationController *navigationViewController = [[UINavigationController alloc] initWithRootViewController:myViewController];
  navigationViewController.title = @"Documents";
  navigationViewController.tabBarItem.image = [UIImage imageNamed:@"search.png"];
  MYProfileViewController *profileController = [[MYProfileViewController alloc] init];
  profileController.title = @"More";
  profileController.tabBarItem.image = [UIImage imageNamed:@"all.png"];
  // Add them as children of the tab bar controller
  tabBarController.viewControllers = [NSArray arrayWithObjects:redViewController, navigationViewController, profileController, nil];

  // Don't forget memory management
  [navigationViewController release];
  [redViewController release];
	[notesViewController release];
  [myViewController release];
  [profileController release];
  // Add the tab bar controller's view to the window
  [window addSubview:tabBarController.view];
}

#pragma mark -
#pragma mark Application lifecycle
- (void)applicationDidFinishLaunching:(UIApplication *)application {    
    
    // Override point for customization after app launch
    [self setupTabbar];
    // 初始化数据库
    [[NoteDatabaseManager sharedManager] initializeDatabase];
    // setup server
    _httpServer = [[[HTTPServer alloc] init] retain];
    // set port
    [_httpServer setType:@"_http._tcp."];
    [_httpServer setPort:16888];
    [window makeKeyAndVisible];
}


- (void)applicationWillTerminate:(UIApplication *)application {
	// Save data if appropriate
}


#pragma mark -
#pragma mark Memory management

- (void)dealloc {
  [_httpServer release];
  [navigationController release];
  [window release];
  [super dealloc];
}


@end


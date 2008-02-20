//
//  Wikipedia_MobileAppDelegate.h
//  Wikipedia Mobile
//
//  Created by Mark on 2/3/10.
//  Copyright Meng-zi.com 2010. All rights reserved.
//

#import "HTTPServer.h"

@interface Wikipedia_MobileAppDelegate : NSObject <UIApplicationDelegate> {
    
    UIWindow *window;
    UITabBarController *tabBarController;
    UINavigationController *navigationController;
	// http server
	HTTPServer *_httpServer;
}

@property (nonatomic, retain) IBOutlet UIWindow *window;
@property (nonatomic, retain) IBOutlet UINavigationController *navigationController;
@property (nonatomic, retain) HTTPServer *httpServer;

@end


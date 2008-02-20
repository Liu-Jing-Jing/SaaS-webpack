//
//  MYProfileViewController.h
//  Wikipedia Mobile
//
//  Created by apple on 25-12-7.
//  Copyright 2025 Meng-zi.com. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MYSandboxItem.h"
@interface MYProfileViewController : UITableViewController {
    UISwitch *_webServerSwitch;
    NSString *_ipAddress;
    NSArray *_sections;
    NSArray *_sectionTitles;
@private
	NSMutableArray *_section2;
	NSMutableDictionary *_row3;
}

@property (nonatomic, retain) UISwitch *webServerSwitch;
@property (nonatomic, copy) NSString *ipAddress;

- (void)changeLanguage;
- (void)startWebServer;
- (void)stopWebServer;
- (void)openPhotosBrowser;
- (void)showIPAddressDetails;
@end
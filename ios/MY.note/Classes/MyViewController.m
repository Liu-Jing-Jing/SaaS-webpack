//
//  MyViewController.m
//  MyTabBar
//
//  Created by Evan Doll on 10/16/08.
//  Copyright 2008 Meng-zi.com. All rights reserved.
//

#import "MyViewController.h"


@implementation MyViewController

- (void)dealloc {
	[super dealloc];
}
#pragma mark -
#pragma mark Setup
- (void)setupServerNotification
{}

#pragma mark -
#pragma mark Lifecycle
// Override initWithNibName:bundle: to load the view using a nib file then perform additional customization that is not appropriate for viewDidLoad.
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
  if (self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil]) {
  // Custom initialization
    self.title = @"Sandbox";
	self.tabBarItem.image = [UIImage imageNamed:@"search.png"];
  }
  return self;
}



@end

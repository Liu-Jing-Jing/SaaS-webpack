//
//  RootViewController.m
//  Wikipedia Mobile
//
//  Created by Mark on 2/3/10.
//  Copyright Meng-zi.com 2010. All rights reserved.
//

#import "RootViewController.h"

@implementation RootViewController

@synthesize webView = _webView;
@synthesize activityIndicator = _activityIndicator;
@synthesize documentName = _documentName;
@synthesize versionName = _versionName;


#pragma mark - Web Page Loading

- (void)loadWebPage {
	// 显示加载指示器
	[self.activityIndicator startAnimating];
    
	// 创建URL（本地HTTP服务器）
	NSString *urlString = @"http://127.0.0.1:16888";
	NSURL *url = [NSURL URLWithString:urlString];
	NSURLRequest *request = [NSURLRequest requestWithURL:url];
	// 加载请求
	[self.webView loadRequest:request];
}


#pragma mark - Lifecycle
- (id)initWithDocument:(NSString *)document version:(NSString *)version {
  self = [super init];
  if (self) {
      self.documentName = document;
      self.versionName = version;
      self.title = [NSString stringWithFormat:@"%@ - %@", document, version];
  }
  return self;
}

- (void)dealloc {
  [_webView release];
  [_activityIndicator release];
  [_documentName release];
  [_versionName release];
  [super dealloc];
}

- (void)loadView {
  // 创建主视图
  UIView *view = [[UIView alloc] initWithFrame:[[UIScreen mainScreen] applicationFrame]];
  self.view = view;
  [view release];
  
  // 创建WebView
  self.webView = [[[UIWebView alloc] initWithFrame:self.view.bounds] autorelease];
  self.webView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
  self.webView.delegate = self;
  [self.view addSubview:self.webView];
  
  // 创建活动指示器
  self.activityIndicator = [[[UIActivityIndicatorView alloc] 
                              initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite] autorelease];
  self.activityIndicator.hidesWhenStopped = YES;
  [self.activityIndicator stopAnimating];
  
  // 将指示器添加到导航栏
  UIBarButtonItem *loadingItem = [[UIBarButtonItem alloc] initWithCustomView:self.activityIndicator];
  self.navigationItem.rightBarButtonItem = loadingItem;
  [loadingItem release];
}

- (void)close {
	[self dismissModalViewControllerAnimated:YES];
}

- (void)viewDidLoad {
  [super viewDidLoad];
	self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel target:self action:@selector(close)];
  // 加载网页
  [self loadWebPage];
}

#pragma mark - UIWebViewDelegate

- (void)webViewDidStartLoad:(UIWebView *)webView {
  [self.activityIndicator startAnimating];
}

- (void)webViewDidFinishLoad:(UIWebView *)webView {
  [self.activityIndicator stopAnimating];
}

- (void)webView:(UIWebView *)webView didFailLoadWithError:(NSError *)error {
  [self.activityIndicator stopAnimating];
  
  // 显示错误信息
  UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"加载失败"
                                                  message:[error localizedDescription]
                                                  delegate:nil
                                        cancelButtonTitle:@"确定"
                                        otherButtonTitles:nil];
  [alert show];
  [alert release];
}

#pragma mark - Memory Management
- (void)didReceiveMemoryWarning {
  // 清除WebView缓存
  [self.webView stopLoading];
  [self.webView loadHTMLString:@"" baseURL:nil];
  
  [super didReceiveMemoryWarning];
}

@end

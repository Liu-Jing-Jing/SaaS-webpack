//
//  RootViewController.h
//  Wikipedia Mobile
//
//  Created by Mark on 2/3/10.
//  Copyright Meng-zi.com 2010. All rights reserved.
//

@interface RootViewController : UIViewController <UIWebViewDelegate> {
    UIWebView *_webView;
    UIActivityIndicatorView *_activityIndicator;
    NSString *_documentName;
    NSString *_versionName;
}

@property (nonatomic, retain) UIWebView *webView;
@property (nonatomic, retain) UIActivityIndicatorView *activityIndicator;
@property (nonatomic, retain) NSString *documentName;
@property (nonatomic, retain) NSString *versionName;
- (id)initWithDocument:(NSString *)document version:(NSString *)version;
@end

#import <Foundation/Foundation.h>

// MARK: - 通知定义（放在最前面）
extern NSString *const MYSandboxDidSelectVersionNotification;
extern NSString *const MYSandboxSelectedVersionKey;
extern NSString *const MYSandboxSelectedPathKey;

// MARK: - 文档项模型
@interface MYSandboxItem : NSObject {
    NSString *_filename;
    NSString *_path;
    NSString *_version;
    NSString *_fullPath;
    BOOL _selected;
}

@property (nonatomic, retain) NSString *filename;
@property (nonatomic, retain) NSString *path;
@property (nonatomic, retain) NSString *version;
@property (nonatomic, retain) NSString *fullPath;
@property (nonatomic, assign) BOOL selected;
// 便利构造器
+ (id)itemWithFilename:(NSString *)filename 
                            path:(NSString *)path 
                         version:(NSString *)version;
// 初始化方法 - 用 id 作为返回类型
- (id)initWithFilename:(NSString *)filename 
                  path:(NSString *)path 
               version:(NSString *)version;

// 设置完整路径
- (void)setFullPathWithBasePath:(NSString *)basePath;

@end
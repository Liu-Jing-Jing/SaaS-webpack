// MYSandboxItem.m
#import "MYSandboxItem.h"

// MARK: - 通知名称定义
NSString *const MYSandboxDidSelectVersionNotification = @"MYSandboxDidSelectVersionNotification";
NSString *const MYSandboxSelectedItemKey = @"selectedItem";
NSString *const MYSandboxSelectedVersionKey = @"selectedVersion";
NSString *const MYSandboxSelectedPathKey = @"selectedPath";

// MARK: - MYSandboxItem 实现
@implementation MYSandboxItem

@synthesize filename = _filename;
@synthesize path = _path;
@synthesize version = _version;
@synthesize fullPath = _fullPath;
@synthesize selected = _selected;
// 便利构造器
+ (id)itemWithFilename:(NSString *)filename 
                            path:(NSString *)path 
                         version:(NSString *)version {
    return [[[self alloc] initWithFilename:filename path:path version:version] autorelease];
}
// 初始化方法 - 返回类型改为 id
- (id)initWithFilename:(NSString *)filename 
                  path:(NSString *)path 
               version:(NSString *)version {
    self = [super init];
    if (self) {
        _filename = [filename copy];
        _path = [path copy];
        _version = [version copy];
        _selected = NO;
        _fullPath = nil;
    }
    return self;
}

// 设置完整路径
- (void)setFullPathWithBasePath:(NSString *)basePath {
    if (_fullPath) {
        [_fullPath release];
    }
    // 注意：iOS 2.x 不支持 stringWithFormat: 的多参数嵌套，分步构建
    NSString *pathComponent = [NSString stringWithFormat:@"%@/%@", self.path, self.version];
    _fullPath = [[NSString stringWithFormat:@"%@/%@", basePath, pathComponent] retain];
}

// 内存管理
- (void)dealloc {
    [_filename release];
    [_path release];
    [_version release];
    [_fullPath release];
    [super dealloc];
}

// 描述方法（便于调试）
- (NSString *)description {
    return [NSString stringWithFormat:@"<MYSandboxItem: filename=%@, version=%@, selected=%@>", 
            _filename, _version, _selected ? @"YES" : @"NO"];
}

@end
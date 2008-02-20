// MYSandboxSection.m
#import "MYSandboxSection.h"
#import "MYSandboxItem.h"

@implementation MYSandboxSection
@synthesize title = _title;
@synthesize detail = _detail;
@synthesize items = _items;
@synthesize selected = _selected;

// 初始化方法 - 返回类型改为 id
- (id)initWithTitle:(NSString *)title 
             detail:(NSString *)detail {
  self = [super init];
  if (self) {
    _title = [title copy];
    _detail = [detail copy];
    _items = [[NSMutableArray alloc] init];
    _selected = NO;
  }
  return self;
}

// 添加文档项
- (void)addItem:(MYSandboxItem *)item {
  if (item) {
    [_items addObject:item];
  }
}

// 根据索引获取文档项
- (MYSandboxItem *)itemAtIndex:(NSUInteger)index {
  if (index < [_items count]) {
    return [_items objectAtIndex:index];
  }
  return nil;
}

// 内存管理
- (void)dealloc {
  [_title release];
  [_detail release];
  [_items release];
  [super dealloc];
}

// 描述方法
- (NSString *)description {
    return [NSString stringWithFormat:@"<MYSandboxSection: title=%@, itemCount=%u>", 
            _title, [_items count]];
}
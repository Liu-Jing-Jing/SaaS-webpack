
#import <Foundation/Foundation.h>
@class MYSandboxItem;
@interface MYSandboxSection : NSObject {
    NSString *_title;
    NSString *_detail;
    NSMutableArray *_items;
    BOOL _selected;
}

@property (nonatomic, retain) NSString *title;
@property (nonatomic, retain) NSString *detail;
@property (nonatomic, retain) NSMutableArray *items;
@property (nonatomic, assign) BOOL selected;

// 初始化方法
- (id)initWithTitle:(NSString *)title 
             detail:(NSString *)detail;

// 添加文档项
- (void)addItem:(MYSandboxItem *)item;

// 根据索引获取文档项
- (MYSandboxItem *)itemAtIndex:(NSUInteger)index;

@end
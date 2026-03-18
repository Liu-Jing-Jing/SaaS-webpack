#import <UIKit/UIKit.h>
#import <sys/utsname.h>

@interface HardwareInfoViewController : UIViewController <UITableViewDataSource, UITableViewDelegate> {
    UITableView *_tableView;
    NSMutableArray *_hardwareSections;
    NSMutableArray *_hardwareData;
}

// 声明属性（非ARC环境使用retain）
@property (nonatomic, retain) UITableView *tableView;
@property (nonatomic, retain) NSMutableArray *hardwareSections;
@property (nonatomic, retain) NSMutableArray *hardwareData;

// 硬件信息获取方法
- (NSString *)getDeviceModel;
- (NSString *)getDeviceCapacity;
- (NSString *)getSystemVersion;
- (NSString *)getCPUInfo;
- (NSString *)getMemoryInfo;
- (NSString *)getUniqueIdentifier;

@end
#import "HardwareInfoViewController.h"
#include <sys/sysctl.h>
#include <sys/statvfs.h>
#include <mach/mach.h>

@implementation HardwareInfoViewController

// 合成属性（非ARC）
@synthesize tableView = _tableView;
@synthesize hardwareSections = _hardwareSections;
@synthesize hardwareData = _hardwareData;


- (void)dealloc {
    // 非ARC环境必须手动释放
    [_tableView release];
    [_hardwareSections release];
    [_hardwareData release];
    [super dealloc];
}


#pragma mark - 硬件信息收集
- (void)collectHardwareData {
	// 每个section对应的数据行
	self.hardwareData = [NSMutableArray array];
	
	// Section 1: 设备信息
	NSMutableArray *deviceInfo = [NSMutableArray array];
	[deviceInfo addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"设备型号", @"title", [self getDeviceModel], @"detail", nil]];
	[deviceInfo addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"设备ID", @"title", [self getUniqueIdentifier], @"detail", nil]];
	
	// Section 2: 存储信息
	NSMutableArray *storageInfo = [NSMutableArray array];
	[storageInfo addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"存储容量", @"title", [self getDeviceCapacity], @"detail", nil]];
	
	// Section 3: 系统信息  
	NSMutableArray *systemInfo = [NSMutableArray array];
	[systemInfo addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"系统版本", @"title", [self getSystemVersion], @"detail", nil]];
	[systemInfo addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"内核版本", @"title", [self getKernelVersion], @"detail", nil]];
    
	// Section 4: 硬件规格
	NSMutableArray *hardwareSpec = [NSMutableArray array];
	NSString * pixelsInfo = [NSString stringWithFormat:@"%.0fx%.0f", [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height];
	[hardwareSpec addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"处理器", @"title", [self getCPUInfo], @"detail", nil]];
	[hardwareSpec addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"内存", @"title", [self getMemoryInfo], @"detail", nil]];
	[hardwareSpec addObject:[NSDictionary dictionaryWithObjectsAndKeys: @"屏幕分辨率", @"title", pixelsInfo, @"detail",
							 nil]];
	// 添加数据到每个section
	[self.hardwareData addObject:deviceInfo];
	[self.hardwareData addObject:storageInfo];
	[self.hardwareData addObject:systemInfo];
	[self.hardwareData addObject:hardwareSpec];
}

#pragma mark - 视图生命周期
- (void)loadView {
  [super loadView];
  // 创建Grouped TableView (iPhone OS 2兼容方式)
  self.tableView = [[[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleGrouped] autorelease];
  self.tableView.dataSource = self;
  self.tableView.delegate = self;
  self.tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
  [self.view addSubview:self.tableView];
}

- (void)viewDidLoad {
  [super viewDidLoad];
  
  // 初始化数据结构
  self.hardwareSections = [NSMutableArray arrayWithObjects: @"设备信息", @"存储信息", @"系统信息", @"硬件规格", nil];
  // 收集硬件数据
  [self collectHardwareData];
}

#pragma mark - 硬件信息获取方法
// 获取设备型号
- (NSString *)getDeviceModel {
    struct utsname systemInfo;
    uname(&systemInfo);
    
    NSString *model = [NSString stringWithCString:systemInfo.machine encoding:NSUTF8StringEncoding];
    
    // 初代iPhone型号映射
    if ([model isEqualToString:@"iPhone1,1"]) {
      return @"iPhone (第一代)";
    } else if ([model isEqualToString:@"iPhone1,2"]) {
      return @"iPhone 3G";
    }
    #warning 修正其他型号
    return model ? model : @"未知";
}

// 获取存储容量 (iPhone OS 2兼容方法)
double get_disk_capacity ()
{
	struct statvfs sfs;
	unsigned long long result = 0;
	double disk_capacity = 0.0;
	const char * path = [NSHomeDirectory() UTF8String];
	if (statvfs(path, &sfs) == 0) {
		// GET
		result = (unsigned long long)sfs.f_frsize  * sfs.f_blocks;
		
		if (result > 0) {
			disk_capacity = result / (1000.0 * 1000.0);
		}
	}
	return disk_capacity;
}

double get_disk_free_capacity ()
{
	struct statvfs sfs;
	unsigned long long result = 0;
	double disk_capacity = 0.0;
	const char * path = [NSHomeDirectory() UTF8String];
	if (statvfs(path, &sfs) == 0) {
		// GET
		result = (unsigned long long) sfs.f_bavail*sfs.f_frsize;
		
		if (result > 0) {
			disk_capacity = result / (1000.0 * 1000.0);
		}
	}
	return disk_capacity;
}

- (NSString *)getDeviceCapacity {
  NSFileManager *fileManager = [NSFileManager defaultManager];
  NSDictionary *fileSystemAttributes = [fileManager fileSystemAttributesAtPath:@"/"];
  // 获取可用容量
  double diskCapicity = get_disk_capacity();
  return [NSString stringWithFormat:@"%.2f GB", diskCapicity/1000.0];
  if (fileSystemAttributes) {
//    NSNumber *totalSize = [fileSystemAttributes objectForKey:NSFileSystemSize];
//    float totalSizeGB = [totalSize floatValue] / (1000 * 1000 * 1000);
//    NSLog(@"%f", totalSizeGB);
//	return [NSString stringWithFormat:@"%.1f GB", totalSizeGB];
    // 初代iPhone通常是4GB、8GB或16GB
//    if (totalSizeGB < 5.0f) return @"4// GB";
//    else if (totalSizeGB < 9.0f) return @"8 GB";
//    else if (totalSizeGB < 17.0f) return @"16 GB";
//    else return [NSString stringWithFormat:@"%.1f GB", totalSizeGB];
  }
    
  return @"未知";
}

// 获取系统版本
- (NSString *)getSystemVersion {
    return [[UIDevice currentDevice] systemVersion];
}

// 获取CPU信息
- (NSString *)getCPUInfo {
  // 初代iPhone是三星S5L8900 412MHz ARM11
  char cpuType[32];
  size_t size = sizeof(cpuType);
    
  if (sysctlbyname("hw.machine", cpuType, &size, NULL, 0) == 0) {
    NSString *machine = [NSString stringWithCString:cpuType encoding:NSUTF8StringEncoding];
    if ([machine hasPrefix:@"iPhone1,1"]) {
	  return @"Samsung S5L8900 ARM11 @ 412 MHz";
    } else if ([machine hasPrefix:@"iPod2,1"]) {
	  return @"Samsung S5L8900 ARM11 @ 412 MHz";
    } else if ([machine hasPrefix:@"iPod3,1"]) {
	  return @"Samsung ARM Cortex-A8 @ 600 MHz";
    }
  }
  return @"ARM Processor";
}

// 获取内存信息
- (NSString *)getMemoryInfo
{
	float totalRAM = [[NSProcessInfo processInfo] physicalMemory];
	return [NSString stringWithFormat:@"%.2f MB", totalRAM / (1024.0f * 1024.0f)];
}

- (NSString *)getMemoryInfo2 {
  // iPhone OS 2兼容的内存获取方式
  int mib[2];
  mib[0] = CTL_HW;
  mib[1] = HW_PHYSMEM;
  
  uint64_t physicalMemory;
  size_t length = sizeof(physicalMemory);
  
  if (sysctl(mib, 2, &physicalMemory, &length, NULL, 0) == 0) {
      float memoryMB = physicalMemory;
      return [NSString stringWithFormat:@"%.0f MB", memoryMB];
  }
  
  return @"128 MB"; // 初代iPhone的标准内存
}

// 获取设备唯一标识符 (iPhone OS 2的方法)
- (NSString *)getUniqueIdentifier {
  UIDevice *device = [UIDevice currentDevice];
  
  // 注意：在iOS 5之后不推荐使用uniqueIdentifier
  if ([device respondsToSelector:@selector(uniqueIdentifier)]) {
      return [device performSelector:@selector(uniqueIdentifier)];
  }
  
  return @"不可用";
}

// 获取内核版本
- (NSString *)getKernelVersion {
  struct utsname systemInfo;
  uname(&systemInfo);
  
  return [NSString stringWithCString:systemInfo.release encoding:NSUTF8StringEncoding];
}

#pragma mark - UITableViewDataSource (iPhone OS 2兼容)
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
  return [self.hardwareSections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
  if (section < [self.hardwareData count]) {
    return [[self.hardwareData objectAtIndex:section] count];
  }
  return 0;
}

#pragma mark - UITableViewDelegate
- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
  if (section < [self.hardwareSections count]) {
    return [self.hardwareSections objectAtIndex:section];
  }
  return nil;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  static NSString *CellIdentifier = @"HardwareInfoCell";
  
  // iPhone OS 2的cell创建方式
  UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
  if (cell == nil) {
	  cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
  }
  
  // 配置cell
  if (indexPath.section < [self.hardwareData count]) {
    NSArray *sectionData = [self.hardwareData objectAtIndex:indexPath.section];
    if (indexPath.row < [sectionData count]) {
      NSDictionary *item = [sectionData objectAtIndex:indexPath.row];
      cell.textLabel.text = [item objectForKey:@"title"];
      cell.detailTextLabel.text = [item objectForKey:@"detail"];
    }
  }
  
  return cell;
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
  return 44.0f;
}

@end
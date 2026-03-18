// Note.m
#import "Note.h"
#import "SBJsonWriter.h"
#import "SBJsonParser.h"

// 用于归档解档的键名
#define kNoteIdKey          @"noteId"
#define kTitleKey           @"title"
#define kContentKey         @"content"
#define kCreatedAtKey       @"createdAt"
#define kRemindAtKey        @"remindAt"
#define kAttachmentKey      @"attachment"
#define kCompletedAtKey     @"completedAt"
#define kUpdatedAtKey       @"updatedAt"

// 静态SBJSON实例（iOS 2.0兼容，不支持+initialize方法）
static SBJsonWriter *sharedJsonWriter = nil;
static SBJsonParser *sharedJsonParser = nil;

@implementation Note

@synthesize noteId = _noteId;
@synthesize title = _title;
@synthesize content = _content;
@synthesize createdAt = _createdAt;
@synthesize remindAt = _remindAt;
@synthesize attachment = _attachment;
@synthesize completedAt = _completedAt;
@synthesize updatedAt = _updatedAt;

#pragma mark - 静态初始化方法

+ (void)initialize {
    if (self == [Note class]) {
        // iOS 2.0可能不支持+initialize，我们提供一个备选方案
        @try {
            sharedJsonWriter = [[SBJsonWriter alloc] init];
            sharedJsonParser = [[SBJsonParser alloc] init];
        }
        @catch (NSException *exception) {
            // 处理异常
        }
    }
}

// 替代initialize的方法，手动初始化
+ (void)initJSONInstances {
    @synchronized(self) {
        if (!sharedJsonWriter) {
            sharedJsonWriter = [[SBJsonWriter alloc] init];
        }
        if (!sharedJsonParser) {
            sharedJsonParser = [[SBJsonParser alloc] init];
        }
    }
}

+ (void)cleanupJSONInstances {
    @synchronized(self) {
        [sharedJsonWriter release];
        sharedJsonWriter = nil;
        [sharedJsonParser release];
        sharedJsonParser = nil;
    }
}

#pragma mark - 初始化方法

- (id)init {
    if (self = [super init]) {
        _noteId = 0;
        _title = [[NSString alloc] init];
        _content = [[NSString alloc] init];
        _createdAt = [[NSDate date] retain];
        _remindAt = nil;
        _attachment = nil;
        _completedAt = nil;
        _updatedAt = [[NSDate date] retain];
        
        // 确保JSON实例已初始化
        [Note initJSONInstances];
    }
    return self;
}

- (id)initWithTitle:(NSString *)title content:(NSString *)content {
    if (self = [self init]) {
        self.title = title;
        self.content = content;
    }
    return self;
}

- (id)initWithDictionary:(NSDictionary *)dict {
    if (self = [self init]) {
        [self setValuesFromDictionary:dict];
    }
    return self;
}

- (id)initWithFMResultSet:(id)resultSet {
    if (self = [self init]) {
        // iOS 2.0兼容的FMResultSet处理
        _noteId = [resultSet intForColumn:@"id"];
        
        NSString *titleStr = [resultSet stringForColumn:@"title"];
        if (titleStr) {
            [_title release];
            _title = [titleStr retain];
        }
        
        NSString *contentStr = [resultSet stringForColumn:@"content"];
        if (contentStr) {
            [_content release];
            _content = [contentStr retain];
        }
        
        // 创建时间
        //double createdAtInterval = [resultSet doubleForColumn:@"created_at"];
//        [_createdAt release];
//        _createdAt = [[NSDate dateWithTimeIntervalSince1970:createdAtInterval] retain];
        
        // 提醒时间（可能为空）
        //if (![resultSet columnIsNull:@"remind_at"]) {
//            double remindAtInterval = [resultSet doubleForColumn:@"remind_at"];
//            _remindAt = [[NSDate dateWithTimeIntervalSince1970:remindAtInterval] retain];
//        }
        
        // 附件数据（可能为空）
        NSData *attachmentData = [resultSet dataForColumn:@"attachment"];
        if (attachmentData) {
            _attachment = [attachmentData retain];
        }
        
        // 完成时间（可能为空）
        //if (![resultSet columnIsNull:@"completed_at"]) {
//            double completedAtInterval = [resultSet doubleForColumn:@"completed_at"];
//            _completedAt = [[NSDate dateWithTimeIntervalSince1970:completedAtInterval] retain];
//        }
        
        // 更新时间
        //double updatedAtInterval = [resultSet doubleForColumn:@"updated_at"];
//        [_updatedAt release];
//        _updatedAt = [[NSDate dateWithTimeIntervalSince1970:updatedAtInterval] retain];
    }
    return self;
}

- (id)initWithJSONString:(NSString *)jsonString {
    if (self = [self init]) {
        NSDictionary *dict = [Note dictionaryFromJSONString:jsonString];
        if (dict) {
            [self setValuesFromDictionary:dict];
        }
    }
    return self;
}

- (id)initWithJSONData:(NSData *)jsonData {
    if (self = [self init]) {
        NSDictionary *dict = [Note dictionaryFromJSONData:jsonData];
        if (dict) {
            [self setValuesFromDictionary:dict];
        }
    }
    return self;
}

- (void)setValuesFromDictionary:(NSDictionary *)dict {
    if (!dict) return;
    
    _noteId = [[dict objectForKey:kNoteIdKey] intValue];
    
    NSString *title = [dict objectForKey:kTitleKey];
    if (title) {
        [_title release];
        _title = [title retain];
    }
    
    NSString *content = [dict objectForKey:kContentKey];
    if (content) {
        [_content release];
        _content = [content retain];
    }
    
    // 日期处理
    id createdAtObj = [dict objectForKey:kCreatedAtKey];
    if (createdAtObj) {
        [_createdAt release];
        if ([createdAtObj isKindOfClass:[NSNumber class]]) {
            _createdAt = [[NSDate dateWithTimeIntervalSince1970:[createdAtObj doubleValue]] retain];
        } else if ([createdAtObj isKindOfClass:[NSString class]]) {
            // 尝试从字符串解析
            NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
            [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
            _createdAt = [[formatter dateFromString:createdAtObj] retain];
        }
        if (!_createdAt) {
            _createdAt = [[NSDate date] retain];
        }
    }
    
    id remindAtObj = [dict objectForKey:kRemindAtKey];
    if (remindAtObj && ![remindAtObj isKindOfClass:[NSNull class]]) {
        [_remindAt release];
        if ([remindAtObj isKindOfClass:[NSNumber class]]) {
            _remindAt = [[NSDate dateWithTimeIntervalSince1970:[remindAtObj doubleValue]] retain];
        } else if ([remindAtObj isKindOfClass:[NSString class]]) {
            NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
            [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
            _remindAt = [[formatter dateFromString:remindAtObj] retain];
        }
    } else {
        [_remindAt release];
        _remindAt = nil;
    }
    
    id attachmentObj = [dict objectForKey:kAttachmentKey];
    if (attachmentObj && ![attachmentObj isKindOfClass:[NSNull class]]) {
        [_attachment release];
        if ([attachmentObj isKindOfClass:[NSData class]]) {
            _attachment = [attachmentObj retain];
        } else if ([attachmentObj isKindOfClass:[NSString class]]) {
            // 可能是Base64编码的字符串
            _attachment = [[NSData alloc] initWithBase64Encoding:attachmentObj];
        }
    } else {
        [_attachment release];
        _attachment = nil;
    }
    
    id completedAtObj = [dict objectForKey:kCompletedAtKey];
    if (completedAtObj && ![completedAtObj isKindOfClass:[NSNull class]]) {
        [_completedAt release];
        if ([completedAtObj isKindOfClass:[NSNumber class]]) {
            _completedAt = [[NSDate dateWithTimeIntervalSince1970:[completedAtObj doubleValue]] retain];
        } else if ([completedAtObj isKindOfClass:[NSString class]]) {
            NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
            [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
            _completedAt = [[formatter dateFromString:completedAtObj] retain];
        }
    } else {
        [_completedAt release];
        _completedAt = nil;
    }
    
    id updatedAtObj = [dict objectForKey:kUpdatedAtKey];
    if (updatedAtObj) {
        [_updatedAt release];
        if ([updatedAtObj isKindOfClass:[NSNumber class]]) {
            _updatedAt = [[NSDate dateWithTimeIntervalSince1970:[updatedAtObj doubleValue]] retain];
        } else if ([updatedAtObj isKindOfClass:[NSString class]]) {
            NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
            [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
            _updatedAt = [[formatter dateFromString:updatedAtObj] retain];
        }
        if (!_updatedAt) {
            _updatedAt = [[NSDate date] retain];
        }
    }
}

#pragma mark - NSCoding协议

- (id)initWithCoder:(NSCoder *)decoder {
    if (self = [super init]) {
        _noteId = [decoder decodeIntForKey:kNoteIdKey];
        _title = [[decoder decodeObjectForKey:kTitleKey] retain];
        _content = [[decoder decodeObjectForKey:kContentKey] retain];
        _createdAt = [[decoder decodeObjectForKey:kCreatedAtKey] retain];
        _remindAt = [[decoder decodeObjectForKey:kRemindAtKey] retain];
        _attachment = [[decoder decodeObjectForKey:kAttachmentKey] retain];
        _completedAt = [[decoder decodeObjectForKey:kCompletedAtKey] retain];
        _updatedAt = [[decoder decodeObjectForKey:kUpdatedAtKey] retain];
        
        // 确保JSON实例已初始化
        [Note initJSONInstances];
    }
    return self;
}

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeInt:_noteId forKey:kNoteIdKey];
    [encoder encodeObject:_title forKey:kTitleKey];
    [encoder encodeObject:_content forKey:kContentKey];
    [encoder encodeObject:_createdAt forKey:kCreatedAtKey];
    [encoder encodeObject:_remindAt forKey:kRemindAtKey];
    [encoder encodeObject:_attachment forKey:kAttachmentKey];
    [encoder encodeObject:_completedAt forKey:kCompletedAtKey];
    [encoder encodeObject:_updatedAt forKey:kUpdatedAtKey];
}

#pragma mark - 工具方法

- (BOOL)isCompleted {
    return (_completedAt != nil);
}

- (BOOL)hasReminder {
    return (_remindAt != nil);
}

- (BOOL)hasAttachment {
    return (_attachment != nil && [_attachment length] > 0);
}

- (NSString *)formattedCreatedDate {
    return [self formatDate:_createdAt];
}

- (NSString *)formattedRemindDate {
    if (!_remindAt) return nil;
    return [self formatDate:_remindAt];
}

- (NSString *)formatDate:(NSDate *)date {
    if (!date) return nil;
    
    NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    
    // iOS 2.0兼容的日期格式化
    @try {
        // 检查是否是今天
        NSCalendar *calendar = [NSCalendar currentCalendar];
        
        // iOS 2.0可能没有这些常量，使用数值代替
        unsigned unitFlags = 1 | 2 | 4; // NSYearCalendarUnit | NSMonthCalendarUnit | NSDayCalendarUnit
        
        NSDateComponents *todayComponents = [calendar components:unitFlags fromDate:[NSDate date]];
        NSDate *today = [calendar dateFromComponents:todayComponents];
        
        NSDateComponents *dateComponents = [calendar components:unitFlags fromDate:date];
        NSDate *targetDate = [calendar dateFromComponents:dateComponents];
        
        // 比较日期
        if ([today isEqualToDate:targetDate]) {
            // 今天，只显示时间
            [formatter setDateFormat:@"HH:mm"];
        } else {
            // 不是今天，显示日期和时间
            [formatter setDateFormat:@"yyyy-MM-dd HH:mm"];
        }
        
        return [formatter stringFromDate:date];
    }
    @catch (NSException *exception) {
        // 如果出错，使用简单格式化
        [formatter setDateFormat:@"yyyy-MM-dd HH:mm"];
        return [formatter stringFromDate:date];
    }
}

- (NSDictionary *)toDictionary {
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    
    [dict setObject:[NSNumber numberWithInt:_noteId] forKey:kNoteIdKey];
    [dict setObject:_title ? _title : @"" forKey:kTitleKey];
    [dict setObject:_content ? _content : @"" forKey:kContentKey];
    
    if (_createdAt) {
        [dict setObject:[NSNumber numberWithDouble:[_createdAt timeIntervalSince1970]] forKey:kCreatedAtKey];
    }
    
    if (_remindAt) {
        [dict setObject:[NSNumber numberWithDouble:[_remindAt timeIntervalSince1970]] forKey:kRemindAtKey];
    } else {
        [dict setObject:[NSNull null] forKey:kRemindAtKey];
    }
    
    if (_attachment) {
        // 对于附件，我们可以选择存储为Base64字符串或NSData
        // 这里存储为Base64字符串以便于JSON序列化
        NSString *base64String = [_attachment base64Encoding];
        if (base64String) {
            [dict setObject:base64String forKey:kAttachmentKey];
        } else {
            [dict setObject:[NSNull null] forKey:kAttachmentKey];
        }
    } else {
        [dict setObject:[NSNull null] forKey:kAttachmentKey];
    }
    
    if (_completedAt) {
        [dict setObject:[NSNumber numberWithDouble:[_completedAt timeIntervalSince1970]] forKey:kCompletedAtKey];
    } else {
        [dict setObject:[NSNull null] forKey:kCompletedAtKey];
    }
    
    if (_updatedAt) {
        [dict setObject:[NSNumber numberWithDouble:[_updatedAt timeIntervalSince1970]] forKey:kUpdatedAtKey];
    }
    
    return [NSDictionary dictionaryWithDictionary:dict];
}

#pragma mark - JSON相关方法（使用SBJSON）

- (NSString *)toJSONString {
    NSDictionary *dict = [self toDictionary];
    return [Note jsonStringFromDictionary:dict];
}

- (NSData *)toJSONData {
    NSDictionary *dict = [self toDictionary];
    return [Note jsonDataFromDictionary:dict];
}

#pragma mark - 文件操作

- (BOOL)saveToFile:(NSString *)filePath {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:self];
    
    if (data) {
        return [data writeToFile:filePath atomically:YES];
    }
    
    return NO;
}

+ (Note *)loadFromFile:(NSString *)filePath {
    if (![[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        return nil;
    }
    
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    
    if (data) {
        @try {
            return [NSKeyedUnarchiver unarchiveObjectWithData:data];
        }
        @catch (NSException *exception) {
            NSLog(@"Failed to unarchive note: %@", exception);
            return nil;
        }
    }
    
    return nil;
}

- (BOOL)saveAsJSONToFile:(NSString *)filePath {
    NSString *jsonString = [self toJSONString];
    if (jsonString) {
        NSData *data = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
        return [data writeToFile:filePath atomically:YES];
    }
    return NO;
}

+ (Note *)loadFromJSONFile:(NSString *)filePath {
    if (![[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        return nil;
    }
    
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    if (data) {
        return [[[Note alloc] initWithJSONData:data] autorelease];
    }
    
    return nil;
}

#pragma mark - 静态JSON工具方法

+ (NSString *)jsonStringFromDictionary:(NSDictionary *)dict {
    if (!dict) return nil;
    
    [self initJSONInstances];
    
    if (!sharedJsonWriter) {
        NSLog(@"SBJsonWriter not initialized");
        return nil;
    }
    
    @try {
        NSString *jsonString = [sharedJsonWriter stringWithObject:dict];
        return jsonString;
    }
    @catch (NSException *exception) {
        NSLog(@"Failed to convert dictionary to JSON: %@", exception);
        return nil;
    }
}

+ (NSDictionary *)dictionaryFromJSONString:(NSString *)jsonString {
    if (!jsonString || [jsonString length] == 0) {
        return nil;
    }
    
    [self initJSONInstances];
    
    if (!sharedJsonParser) {
        NSLog(@"SBJsonParser not initialized");
        return nil;
    }
    
    @try {
        NSDictionary *dict = [sharedJsonParser objectWithString:jsonString];
        
        // 确保返回的是字典类型
        if ([dict isKindOfClass:[NSDictionary class]]) {
            return dict;
        } else {
            NSLog(@"JSON string does not represent a dictionary");
            return nil;
        }
    }
    @catch (NSException *exception) {
        NSLog(@"Failed to parse JSON string: %@", exception);
        return nil;
    }
}

+ (NSData *)jsonDataFromDictionary:(NSDictionary *)dict {
    NSString *jsonString = [self jsonStringFromDictionary:dict];
    if (jsonString) {
        return [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    }
    return nil;
}

+ (NSDictionary *)dictionaryFromJSONData:(NSData *)jsonData {
    if (!jsonData || [jsonData length] == 0) {
        return nil;
    }
    
    NSString *jsonString = [[[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding] autorelease];
    return [self dictionaryFromJSONString:jsonString];
}

#pragma mark - 描述方法

- (NSString *)description {
    return [NSString stringWithFormat:@"<Note: %p> id=%d, title=%@, created=%@, updated=%@", 
            self, _noteId, _title, [self formattedCreatedDate], [self formatDate:_updatedAt]];
}

#pragma mark - 内存管理

- (void)dealloc {
    [_title release];
    [_content release];
    [_createdAt release];
    [_remindAt release];
    [_attachment release];
    [_completedAt release];
    [_updatedAt release];
    
    [super dealloc];
}

@end
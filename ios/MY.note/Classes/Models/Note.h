// Note.h
#import <Foundation/Foundation.h>

// 前向声明SBJSON类以避免循环引用
@class SBJsonWriter;
@class SBJsonParser;

@interface Note : NSObject <NSCoding> {
    NSInteger _noteId;
    NSString *_title;
    NSString *_content;
    NSDate *_createdAt;
    NSDate *_remindAt;
    NSData *_attachment;
    NSDate *_completedAt;
    NSDate *_updatedAt;
}

@property (nonatomic, assign) NSInteger noteId;
@property (nonatomic, retain) NSString *title;
@property (nonatomic, retain) NSString *content;
@property (nonatomic, retain) NSDate *createdAt;
@property (nonatomic, retain) NSDate *remindAt;
@property (nonatomic, retain) NSData *attachment;
@property (nonatomic, retain) NSDate *completedAt;
@property (nonatomic, retain) NSDate *updatedAt;

// 初始化方法
- (id)init;
- (id)initWithTitle:(NSString *)title content:(NSString *)content;
- (id)initWithDictionary:(NSDictionary *)dict;
- (id)initWithFMResultSet:(id)resultSet; // 兼容iOS 2.0的FMResultSet
- (id)initWithJSONString:(NSString *)jsonString;
- (id)initWithJSONData:(NSData *)jsonData;

// 工具方法
- (BOOL)isCompleted;
- (BOOL)hasReminder;
- (BOOL)hasAttachment;
- (NSString *)formattedCreatedDate;
- (NSString *)formattedRemindDate;
- (NSDictionary *)toDictionary;

// JSON相关方法（使用SBJSON）
- (NSString *)toJSONString;
- (NSData *)toJSONData;

// 文件操作
- (BOOL)saveToFile:(NSString *)filePath;
+ (Note *)loadFromFile:(NSString *)filePath;
- (BOOL)saveAsJSONToFile:(NSString *)filePath;
+ (Note *)loadFromJSONFile:(NSString *)filePath;

// 静态JSON工具方法
+ (NSString *)jsonStringFromDictionary:(NSDictionary *)dict;
+ (NSDictionary *)dictionaryFromJSONString:(NSString *)jsonString;
+ (NSData *)jsonDataFromDictionary:(NSDictionary *)dict;
+ (NSDictionary *)dictionaryFromJSONData:(NSData *)jsonData;

@end
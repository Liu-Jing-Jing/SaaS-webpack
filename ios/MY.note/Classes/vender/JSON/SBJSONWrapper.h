// SBJSONWrapper.h
#import <Foundation/Foundation.h>

@class SBJsonWriter;
@class SBJsonParser;

@interface SBJSONWrapper : NSObject {
    SBJsonWriter *_jsonWriter;
    SBJsonParser *_jsonParser;
}

+ (SBJSONWrapper *)sharedInstance;

// 序列化
- (NSString *)stringFromObject:(id)object;
- (NSString *)stringFromObject:(id)object error:(NSError **)error;

// 反序列化
- (id)objectFromString:(NSString *)jsonString;
- (id)objectFromString:(NSString *)jsonString error:(NSError **)error;

// 文件操作
- (BOOL)writeObject:(id)object toJSONFile:(NSString *)filePath;
- (id)objectFromJSONFile:(NSString *)filePath;

@end
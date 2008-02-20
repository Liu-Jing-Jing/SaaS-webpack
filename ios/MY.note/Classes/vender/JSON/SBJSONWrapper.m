// SBJSONWrapper.m
#import "SBJSONWrapper.h"
#import "SBJsonWriter.h"
#import "SBJsonParser.h"

@implementation SBJSONWrapper

static SBJSONWrapper *sharedInstance = nil;

+ (SBJSONWrapper *)sharedInstance {
    @synchronized(self) {
        if (sharedInstance == nil) {
            sharedInstance = [[self alloc] init];
        }
    }
    return sharedInstance;
}

- (id)init {
    if (self = [super init]) {
        _jsonWriter = [[SBJsonWriter alloc] init];
        _jsonParser = [[SBJsonParser alloc] init];
        
        // 配置SBJSON选项（iOS 2.0兼容）
        [_jsonWriter setHumanReadable:YES];
        [_jsonWriter setSortKeys:YES];
    }
    return self;
}

- (NSString *)stringFromObject:(id)object {
    return [self stringFromObject:object error:nil];
}

- (NSString *)stringFromObject:(id)object error:(NSError **)error {
    if (!object) {
        if (error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:1001 
                                     userInfo:@{NSLocalizedDescriptionKey: @"Object is nil"}];
        }
        return nil;
    }
    
    @try {
        NSString *jsonString = [_jsonWriter stringWithObject:object];
        if (!jsonString && error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:1002 
                                     userInfo:@{NSLocalizedDescriptionKey: @"Failed to serialize object to JSON"}];
        }
        return jsonString;
    }
    @catch (NSException *exception) {
        if (error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:1003 
                                     userInfo:@{NSLocalizedDescriptionKey: [exception reason]}];
        }
        return nil;
    }
}

- (id)objectFromString:(NSString *)jsonString {
    return [self objectFromString:jsonString error:nil];
}

- (id)objectFromString:(NSString *)jsonString error:(NSError **)error {
    if (!jsonString || [jsonString length] == 0) {
        if (error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:2001 
                                     userInfo:@{NSLocalizedDescriptionKey: @"JSON string is empty"}];
        }
        return nil;
    }
    
    @try {
        id object = [_jsonParser objectWithString:jsonString];
        if (!object && error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:2002 
                                     userInfo:@{NSLocalizedDescriptionKey: @"Failed to parse JSON string"}];
        }
        return object;
    }
    @catch (NSException *exception) {
        if (error) {
            *error = [NSError errorWithDomain:@"SBJSONWrapper" 
                                         code:2003 
                                     userInfo:@{NSLocalizedDescriptionKey: [exception reason]}];
        }
        return nil;
    }
}

- (BOOL)writeObject:(id)object toJSONFile:(NSString *)filePath {
    NSString *jsonString = [self stringFromObject:object];
    if (!jsonString) {
        return NO;
    }
    
    NSData *data = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    return [data writeToFile:filePath atomically:YES];
}

- (id)objectFromJSONFile:(NSString *)filePath {
    if (![[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        return nil;
    }
    
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    if (!data) {
        return nil;
    }
    
    NSString *jsonString = [[[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] autorelease];
    return [self objectFromString:jsonString];
}

- (void)dealloc {
    [_jsonWriter release];
    [_jsonParser release];
    [super dealloc];
}

@end
#import <Foundation/Foundation.h>

@interface MYLanguageModel : NSObject {
	NSString *_language;
	NSString *_path;
	BOOL _checked;
}

@property (nonatomic, retain) NSString *language;
@property (nonatomic, retain) NSString *path;
@property (nonatomic, assign) BOOL checked;

- (id)initWithDictionary:(NSDictionary *)dictionary;

@end

// SQLiteResultSet.h
#import <Foundation/Foundation.h>
#import <sqlite3.h>

@interface SQLiteResultSet : NSObject {
    sqlite3_stmt *statement;
    NSMutableArray *columnNames;
    NSMutableDictionary *currentRow;
    BOOL hasRow;
}

- (id)initWithStatement:(sqlite3_stmt *)stmt;
- (BOOL)next;
- (void)close;
- (NSInteger)intForColumn:(NSString *)columnName;
- (NSString *)stringForColumn:(NSString *)columnName;
- (double)doubleForColumn:(NSString *)columnName;
- (NSData *)dataForColumn:(NSString *)columnName;
- (BOOL)columnIsNull:(NSString *)columnName;

@end

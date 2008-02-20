// SQLiteResultSet.m
#import "SQLiteResultSet.h"

@implementation SQLiteResultSet

- (id)initWithStatement:(sqlite3_stmt *)stmt {
    if (self = [super init]) {
        statement = stmt;
        columnNames = [[NSMutableArray alloc] init];
        currentRow = [[NSMutableDictionary alloc] init];
        hasRow = NO;
        
        // Cache column names
        int columnCount = sqlite3_column_count(statement);
        for (int i = 0; i < columnCount; i++) {
            const char *name = sqlite3_column_name(statement, i);
            [columnNames addObject:[NSString stringWithUTF8String:name]];
        }
    }
    return self;
}

- (BOOL)next {
    int result = sqlite3_step(statement);
    
    if (result == SQLITE_ROW) {
        hasRow = YES;
        [currentRow removeAllObjects];
        
        int columnCount = sqlite3_column_count(statement);
        for (int i = 0; i < columnCount; i++) {
            NSString *columnName = [columnNames objectAtIndex:i];
            
            int type = sqlite3_column_type(statement, i);
            id value = nil;
            
            switch (type) {
                case SQLITE_INTEGER:
                    value = [NSNumber numberWithInt:sqlite3_column_int(statement, i)];
                    break;
                case SQLITE_FLOAT:
                    value = [NSNumber numberWithDouble:sqlite3_column_double(statement, i)];
                    break;
                case SQLITE_TEXT:
                    const char *text = (const char *)sqlite3_column_text(statement, i);
                    if (text) {
                        value = [NSString stringWithUTF8String:text];
                    }
                    break;
                case SQLITE_BLOB:
                    const void *blob = sqlite3_column_blob(statement, i);
                    int bytes = sqlite3_column_bytes(statement, i);
                    if (blob && bytes > 0) {
                        value = [NSData dataWithBytes:blob length:bytes];
                    }
                    break;
                case SQLITE_NULL:
                default:
                    value = [NSNull null];
                    break;
            }
            
            if (value) {
                [currentRow setObject:value forKey:columnName];
            }
        }
        return YES;
    } else if (result == SQLITE_DONE) {
        hasRow = NO;
        return NO;
    } else {
        NSLog(@"SQLite error: %s", sqlite3_errmsg(sqlite3_db_handle(statement)));
        hasRow = NO;
        return NO;
    }
}

- (void)close {
    if (statement) {
        sqlite3_finalize(statement);
        statement = NULL;
    }
}

- (NSInteger)intForColumn:(NSString *)columnName {
    if (!hasRow) return 0;
    
    id value = [currentRow objectForKey:columnName];
    if (value && [value isKindOfClass:[NSNumber class]]) {
        return [value intValue];
    }
    return 0;
}

- (NSString *)stringForColumn:(NSString *)columnName {
    if (!hasRow) return nil;
    
    id value = [currentRow objectForKey:columnName];
    if (value && [value isKindOfClass:[NSString class]]) {
        return value;
    }
    return nil;
}

- (double)doubleForColumn:(NSString *)columnName {
    if (!hasRow) return 0.0;
    
    id value = [currentRow objectForKey:columnName];
    if (value && [value isKindOfClass:[NSNumber class]]) {
        return [value doubleValue];
    }
    return 0.0;
}

- (NSData *)dataForColumn:(NSString *)columnName {
    if (!hasRow) return nil;
    
    id value = [currentRow objectForKey:columnName];
    if (value && [value isKindOfClass:[NSData class]]) {
        return value;
    }
    return nil;
}

- (BOOL)columnIsNull:(NSString *)columnName {
    if (!hasRow) return YES;
    
    id value = [currentRow objectForKey:columnName];
    return (value == nil || [value isKindOfClass:[NSNull class]]);
}

- (void)dealloc {
    [self close];
    [columnNames release];
    [currentRow release];
    [super dealloc];
}

@end

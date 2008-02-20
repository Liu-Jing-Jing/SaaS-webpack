// NoteDatabaseManager.h
#import <Foundation/Foundation.h>

@class Note;
@class SQLiteResultSet;
@class SQLiteWrapper;
@interface NoteDatabaseManager : NSObject {
  SQLiteWrapper *dbWrapper;
}

+ (NoteDatabaseManager *)sharedManager;
- (BOOL)initializeDatabase;
- (NSInteger)addNote:(Note *)note;
- (BOOL)updateNote:(Note *)note;
- (BOOL)deleteNote:(NSInteger)noteId;
- (NSMutableArray *)getAllNotes;
- (Note *)getNoteById:(NSInteger)noteId;

@end

@interface Note : NSObject {
  NSInteger noteId;
  NSString *title;
  NSString *content;
  NSDate *createdAt;
  NSDate *remindAt;
  NSData *attachment;
  NSDate *completedAt;
  NSDate *updatedAt;
}

@property (nonatomic, assign) NSInteger noteId;
@property (nonatomic, retain) NSString *title;
@property (nonatomic, retain) NSString *content;
@property (nonatomic, retain) NSDate *createdAt;
@property (nonatomic, retain) NSDate *remindAt;
@property (nonatomic, retain) NSData *attachment;
@property (nonatomic, retain) NSDate *completedAt;
@property (nonatomic, retain) NSDate *updatedAt;

- (id)initWithResultSet:(SQLiteResultSet *)rs;

@end
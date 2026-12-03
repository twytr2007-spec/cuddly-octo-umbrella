#import <UIKit/UIKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

%hook UIDocumentPickerViewController

// iOS 14+ (الفتح، وليس التصدير)
- (instancetype)initForOpeningContentTypes:(NSArray<UTType *> *)types {
    return [self initForOpeningContentTypes:types asCopy:YES];
}
- (instancetype)initForOpeningContentTypes:(NSArray<UTType *> *)types asCopy:(BOOL)asCopy {
    return %orig(types, YES);
}

// الواجهة القديمة
- (instancetype)initWithDocumentTypes:(NSArray<NSString *> *)types inMode:(UIDocumentPickerMode)mode {
    if (mode == UIDocumentPickerModeOpen) mode = UIDocumentPickerModeImport;
    return %orig(types, mode);
}
%end

// حتى لا ينهار التطبيق إذا فشل الوصول
%hook NSURL
- (BOOL)startAccessingSecurityScopedResource {
    BOOL ok = %orig;
    return ok ?: self.isFileURL;
}
%end

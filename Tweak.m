#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

static void fpf_swizzle(Class c, SEL a, SEL b) {
    Method m1 = class_getInstanceMethod(c, a);
    Method m2 = class_getInstanceMethod(c, b);
    if (m1 && m2) method_exchangeImplementations(m1, m2);
}

@implementation UIDocumentPickerViewController (FPFix)

- (instancetype)fpf_initForOpeningContentTypes:(NSArray *)types {
    return [self initForOpeningContentTypes:types asCopy:YES];
}

- (instancetype)fpf_initForOpeningContentTypes:(NSArray *)types asCopy:(BOOL)asCopy {
    return [self fpf_initForOpeningContentTypes:types asCopy:YES];
}

- (instancetype)fpf_initWithDocumentTypes:(NSArray *)types inMode:(NSUInteger)mode {
    if (mode == 1) mode = 0; // Open -> Import
    return [self fpf_initWithDocumentTypes:types inMode:mode];
}

@end

@implementation NSURL (FPFix)

- (BOOL)fpf_startAccessingSecurityScopedResource {
    BOOL ok = [self fpf_startAccessingSecurityScopedResource];
    return ok ?: self.isFileURL;
}

@end

__attribute__((constructor))
static void fpf_setup(void) {
    Class p = [UIDocumentPickerViewController class];
    fpf_swizzle(p, @selector(initForOpeningContentTypes:),
                   @selector(fpf_initForOpeningContentTypes:));
    fpf_swizzle(p, @selector(initForOpeningContentTypes:asCopy:),
                   @selector(fpf_initForOpeningContentTypes:asCopy:));
    fpf_swizzle(p, @selector(initWithDocumentTypes:inMode:),
                   @selector(fpf_initWithDocumentTypes:inMode:));
    fpf_swizzle([NSURL class], @selector(startAccessingSecurityScopedResource),
                   @selector(fpf_startAccessingSecurityScopedResource));
}

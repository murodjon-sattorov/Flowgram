#ifndef Flowgram_FastBlur_h
#define Flowgram_FastBlur_h

#import <Foundation/Foundation.h>

#import <FastBlur/ApplyScreenshotEffect.h>

void imageFastBlur(int imageWidth, int imageHeight, int imageStride, void * _Nonnull pixels);
void flowgramFastBlurMore(int imageWidth, int imageHeight, int imageStride, void * _Nonnull pixels);
void stickerThumbnailAlphaBlur(int imageWidth, int imageHeight, int imageStride, void * _Nonnull pixels);
void flowgramBrightenImage(int imageWidth, int imageHeight, int imageStride, void * _Nonnull pixels);

#endif

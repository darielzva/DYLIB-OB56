#include "PanelIdentity.h"
#include <cstdint>
#include <cstdlib>
#include <cstring>
#ifdef __APPLE__
#include <CommonCrypto/CommonDigest.h>
#else
#include <openssl/sha.h>
#endif
static volatile const char kTitle[] __attribute__((used))="DIDIER XIT IOS - OB56";
static volatile const char kChannel[] __attribute__((used))="https://t.me/didierxit7";
static const uint8_t kSeal[32]={0xa7,0xbe,0xc5,0x9f,0xa6,0x8f,0x03,0x55,0x39,0xa3,0xbb,0x55,0xf0,0xea,0x10,0x1f,0xeb,0xeb,0xcb,0x4f,0x5c,0xcf,0x72,0xe9,0x07,0x48,0x27,0x80,0xb1,0xb9,0x88,0xe3};
void PanelVerifyIdentity() {
    uint8_t bytes[sizeof(kTitle)+sizeof(kChannel)],digest[32];
    for(size_t i=0;i<sizeof(kTitle);++i)bytes[i]=kTitle[i];
    for(size_t i=0;i<sizeof(kChannel);++i)bytes[sizeof(kTitle)+i]=kChannel[i];
#ifdef __APPLE__
    CC_SHA256(bytes,sizeof(bytes),digest);
#else
    SHA256(bytes,sizeof(bytes),digest);
#endif
    if(std::memcmp(digest,kSeal,sizeof(digest))) std::abort();
}
const char* PanelTitle(){PanelVerifyIdentity();return const_cast<const char*>(kTitle);}
const char* PanelChannel(){PanelVerifyIdentity();return const_cast<const char*>(kChannel);}

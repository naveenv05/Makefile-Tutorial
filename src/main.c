#include<stdio.h>
#include "magic.h"
#include "magic2.h"
extern const char msg[];

int main()
{
    printf("%s \n",msg);
    printf("Test value1:%d Test Value2:%d \n",TEST_VALUE1,TEST_VALUE2);
    return 0;
}
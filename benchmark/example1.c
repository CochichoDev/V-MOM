#define MAX_VALUE 10000;

int main(void) {
    int counter = 0;
    for(short i = 0; i < MAX_VALUE; ++i) {
        if(!(i & 0x1))
            counter++;
    }
    return 0;
}
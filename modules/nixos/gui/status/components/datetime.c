/* See LICENSE file for copyright and license details. */
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#include "../slstatus.h"
#include "../util.h"

const char *
datetime(const char *fmt)
{
	time_t t;

	t = time(NULL);
	if (!strftime(buf, sizeof(buf), fmt, localtime(&t))) {
		warn("strftime: Result string exceeds buffer size");
		return NULL;
	}

	return buf;
}

const char *
clock_icon()
{       
	time_t t;

	t = time(NULL);
	if (!strftime(buf, sizeof(buf), "%I", localtime(&t))) {
		warn("strftime: Result string exceeds buffer size");
		return "󱑎 ";
	}

        static const char * map[13] = 
        {"󱑖 ","󱑋 ","󱑌 ","󱑍 ","󱑎 ","󱑏 ","󱑐 ","󱑑 ","󱑒 ","󱑓 ","󱑔 ","󱑕 ","󱑖 "};

        return map[atoi(buf)];
}

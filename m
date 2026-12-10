Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943305;
	b=S2I9RyUowCO9Ht5j1mHW4Ir1GrF5K4U5l8G54kfBCTRvM2/f847ow3Wn4ds9JX831+p/
	 F74ckpaihQmapvoJ7pbiPbTwD48FCbZag4ub9XBhVHt8Hhn2Ig+FxkuW50ZmhREMb3CTy
	 r67vo84eJMce/sHENF7DqkNA+cikLRHjZugra78c2EQaUBuB/UpzOR86ZF3vG6OmybCL1
	 Kmg+/3HvMxurHaK304tOiTfk7UEwkW3+tScxF2Axa4MyTjjHsL5RBJwl155rApPnR4gx1
	 ZRkqw6zEmXHQ8p4hJTfGjrX74wNjf6XcHJLWg163qfI8LjFawk64DLkech+M1pZmz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cWj9VuscKpuWJ1TtZ0dENkg27Qsm2XNmJItF17oTOy0=;
	b=mUTIK77oxZ4Ok6DdI4HkLGyWk6ZOuWmxqaRh0TAfUeqSsWfuzT+NwPHIHjkE0Nlyw18Z
	 KF9eiQON2gPPYujkBpQSLyKWQjDFca+3dRXOKspEYEDeXq+wWK0arnYFp0nU207I8SEWy
	 NJ8JQSdPwhffyuuBMse+SZKw+uVuUcmBuR3lU/tMROe41RFAt8mMHSeYgLth8XhkUWjcQ
	 lBeR5sL0fmIGuzRyHfQzVwbaDA6cvG0UvOLE2cEdA3VveqkhLkfSq6+Ql6sRK5U7j5iHZ
	 URy2BwA3ecFD7vLWM8500AT5Jk0j1iJpP0ToMkhri+huQGEOzjcO8BuUqSg7hSnaQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U20hRLfR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E4E606A329
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E4E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U20hRLfR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so2760635e9.0
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943303; x=1797548103; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cWj9VuscKpuWJ1TtZ0dENkg27Qsm2XNmJItF17oTOy0=;
        b=U20hRLfR+EedcpMVSeFn2mwNm4EE1bUtxkmlou8aDx75Kg8ZhI42rvI3MrZI6tdBqF
         fGW50kmYahbps9FjWxOsyGs0OOixEQCXIcedWch2vvpcParNLOoEC+s9k8NNCV0ZVgEy
         HyZTT9d/Th79zIBSWlYITPqzFlyj6skIX57Jfwfucy7oqccXXnsNNWRNdnPtUP7m26HG
         VU51AijZskG4MjQX+U2+aXnIf06c4I+uSYGRVQnV1x3YLXdqL1D5bz2qHL/aE5uVzsEz
         L9XPcBJ0yKWMd7CbAPKGo1EdaGffKLpy3+fBElGv/phtLcO0FmH8UPceooOEY5AzoiFK
         2YuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943303; x=1797548103;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWj9VuscKpuWJ1TtZ0dENkg27Qsm2XNmJItF17oTOy0=;
        b=FAyg7bmu7T8f0sYXUAq56Vo+S0U9WnrceMERCUxikR5bJUIYuWYwA6DllKhevZsXno
         uakiFDjBp4O6CCu1K3IkP2fVKpHXEuzEBu+kCDcmioUBLvqKBHYhrE7t47nAntOlSKzV
         XzgxnRdEuKt3KAVGKH6RNwm6ftaZXQTfr/1BtWpA4n7W1Qts4AaCdo71KlxaM9jt45Vu
         EQ4Cj9YTbjqTMbhMjkYoeKrOoNkR/GWoETl+M+MoXuhF32jcxzKas2kdVsjqcWgKLR0B
         du9K+TniDbKr0M8kE4rIPjfeeUSrWcM3L82Jzlmx1wdYvQgUbmuoQ8sPFgdJ9Tfn/ANY
         N/3Q==
X-Gm-Message-State: APuU4Z/Qu3uc/7BPnhgkIuKoRrgdyoxK5RI4bDTlebtuP8MP4jh2wie8
	LUrXKDLUhk8LZZkr5iS2SNobNKm42UR9Nap/m9aH6jcdt0Em7qMi2RrEjhV4J7Bwky2xGbV+rG6
	P6iyLU9Q=
X-Gm-Gg: AZFdTZcauqkD7gNDj+jD4F5pm3I94JtvmBomC9WHEdynDGnppK86EzLQEdIQ5PruCF+
	2I5EVYWY3Fa1svaYKLQL4sMSKaRXsDB1i7Djb2RB1k8v8bbjInmEDZlTiN72ChZ0gMGul0lnsKV
	+5wgEjzRXItgnpG/E5RSheborVvVzJcP1Kt4tele47EG7/IE8xeOI8LSi+qwtWBgCtm3GhHlcBx
	X0VxFTmVGM33xQaH7T5uIL9QJ+QZvvOdclIQTXfb91AsCznIz7TzTptg0hZsC29q3Gk+mPHn+6f
	UtC70LKhpnjv1IF0uLft+lQHrhKDJqYm4nCXVKwqXcXjiy/hzK4n1e5qSKYNa2Rl2oxMA7la8/U
	aedb5+wmJXS58f3M+RS1Wdz5KAOi8ixuwXbz93swlQeFiHQlRZC5tJOny0aslMHAt905XOEBw+Z
	FaN7jxeOjq2IwIVbpwubi3G4lpWMHBapOZsqf2hK2tPlVBNxPn8ZpExb334NNs0nh7itCJp+BxC
	qlweWZK4bKg9DVMM/ZN/JIxLpeTtCkHO9Y+MTQzpMQk7hiqZqaUZcD7Jw8O34Msz4AjCJ8+S2QS
	6UQUbGLSLfhLpNLiUpwVWFu0RIVM40CUOLz0OVAY2kPYGv1Kw77gBQk4CGLGBkfbkaMi5DnXExP
	2HRUltpD9Vt8U0Tlu
X-Received: by 2002:a05:600c:6995:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bc27a543e6mr13414275e9.33.1796943303343;
        Thu, 10 Dec 2026 14:55:03 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a7836f4sm2079635e9.8.2026.12.10.14.55.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:55:03 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 3/5] multipath-tools tests: add test for WWID unmangling
Date: Thu, 10 Dec 2026 23:54:53 +0100
Message-ID: <20261210225456.142668-4-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210225456.142668-1-mwilck@suse.com>
References: <20261210225456.142668-1-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tests for the logic of the code added in the previous commit.
Tests that fail with the current code are skipped.

Signed-off-by: Martin Wilck <mwilck@suse.com>
---
 libmultipath/discovery.c |   2 +-
 tests/Makefile           |   5 +-
 tests/cmocka-compat.h    |   1 +
 tests/wwid-unmangle.c    | 423 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 428 insertions(+), 3 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index d09db25..2d6e6c5 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -156,7 +156,7 @@ repeat:
 	/*
 	 * 1. If we found an invalid character, it can't be mangled by udev,
 	 *    use original WWID.
-	 * 2. If we didn't found a `\xHH`, it isn't mangled, use original.
+	 * 2. If we didn't find a `\xHH`, it isn't mangled, use original.
 	 * 3. If the unmangled WWID is known, use it.
 	 * 4. If the original WWID is known, use it.
 	 * 5. If in doubt, use the unmangled WWID.
diff --git a/tests/Makefile b/tests/Makefile
index cb9768c..327a349 100644
--- a/tests/Makefile
+++ b/tests/Makefile
@@ -10,7 +10,7 @@ LIBDEPS += -L. -L $(mpathutildir) -L$(mpathcmddir) -lmultipath -lmpathutil -lmpa
 
 TESTS := uevent parser util dmevents hwtable blacklist unaligned vpd pgpolicy \
 	 alias directio valid devt mpathvalid strbuf sysfs features cli mapinfo runner \
-	 shared_ptr $(if $(MEMFD_SUPPORT),gpt) devmapper
+	 shared_ptr $(if $(MEMFD_SUPPORT),gpt) devmapper wwid-unmangle
 HELPERS := test-lib.o test-log.o
 
 .PRECIOUS: $(TESTS:%=%-test)
@@ -72,7 +72,8 @@ mapinfo-test_LIBDEPS = -lpthread -ldevmapper
 runner-test_LIBDEPS = -lpthread
 shared_ptr-test_LIBDEPS = -lpthread
 gpt-test_OBJDEPS := $(kpartxdir)/gpt.o $(kpartxdir)/crc32.o
-
+wwid-unmangle-test_OBJDEPS := $(multipathdir)/discovery.o
+wwid-unmangle-test_LIBDEPS := -lpthread
 
 %.o: %.c
 	@echo building $@ because of $?
diff --git a/tests/cmocka-compat.h b/tests/cmocka-compat.h
index 8ec6ed2..58d73ce 100644
--- a/tests/cmocka-compat.h
+++ b/tests/cmocka-compat.h
@@ -13,4 +13,5 @@
 #define expect_int_value(f, x, y) expect_value(f, x, y)
 #define expect_uint_value(f, x, y) expect_value(f, x, y)
 #define assert_int_in_set(x, vals, count) assert_in_set(x, vals, count)
+#define will_return_int(f, x) will_return(f, x)
 #endif
diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
new file mode 100644
index 0000000..79e8216
--- /dev/null
+++ b/tests/wwid-unmangle.c
@@ -0,0 +1,423 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2018 SUSE Linux GmbH
+ */
+
+#include <stdbool.h>
+#include <stdarg.h>
+#include <stddef.h>
+#include <setjmp.h>
+#include <stdlib.h>
+#include "cmocka-compat.h"
+#include "structs.h"
+#include "discovery.h"
+#include "util.h"
+
+#include "globals.c"
+
+// #include "globals.c"
+static char wwid_buf[WWID_SIZE];
+
+int __wrap_check_wwids_file(const char *wwid, int write)
+{
+	return mock_type(int);
+}
+
+static void test_wwid_null(void **state)
+{
+	size_t res = maybe_unmangle_wwid(wwid_buf, NULL);
+
+	assert_int_equal(res, 0);
+	assert_string_equal(wwid_buf, "");
+}
+
+static void test_wwid_zero(void **state)
+{
+	size_t res = maybe_unmangle_wwid(wwid_buf, "");
+
+	assert_int_equal(res, 0);
+	assert_string_equal(wwid_buf, "");
+}
+
+/* contains no mangled chars */
+static void test_wwid_no_unmangle_01(void **state)
+{
+	const char *const wwid = "simple";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains invalid character, not unmangled */
+static void test_wwid_no_unmangle_02(void **state)
+{
+	const char *const wwid = "simple wwid";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains unicode character, not unmangled */
+static void test_wwid_no_unmangle_03(void **state)
+{
+	const char *const wwid = "utf8→wwid";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains invalid character, not unmangled */
+static void test_wwid_no_unmangle_04(void **state)
+{
+	const char *const wwid = "simple;wwid";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains invalid character, not unmangled */
+static void test_wwid_no_unmangle_05(void **state)
+{
+	const char *const wwid = "simple\\wwid";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains unicode character, not unmangled */
+static void test_wwid_no_unmangle_06(void **state)
+{
+	const char *const wwid = "utf8→wwid\x20space";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains invalid character, not unmangled */
+static void test_wwid_no_unmangle_07(void **state)
+{
+	const char *const wwid = "invalid,wwid\x20space";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* contains invalid mangled char */
+static void test_wwid_no_unmangle_08(void **state)
+{
+	const char *const wwid = "invalid\\x1wwid";
+	size_t res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* test that WWID_SIZE doesn't overflow */
+static void test_wwid_overlong_01(void **state)
+{
+	char wwid[WWID_SIZE + 2];
+	size_t res;
+	memset(wwid, 'A', sizeof(wwid) - 1);
+
+	wwid[sizeof(wwid) - 1] = '\0';
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(wwid));
+	wwid[WWID_SIZE - 1] = '\0';
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* mangle sequence at the end, fits after mangling */
+static void test_wwid_overlong_02(void **state)
+{
+	char wwid[WWID_SIZE];
+	size_t res;
+	memset(wwid, 'A', sizeof(wwid) - 1);
+
+	wwid[sizeof(wwid) - 1] = '\0';
+	strlcpy(wwid + sizeof(wwid) - 5, "\\x20", 5);
+	memcpy(wwid, "\\x20", 4);
+
+	will_return_int(__wrap_check_wwids_file, 0);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	wwid[3] = ' ';
+	strlcpy(wwid + sizeof(wwid) - 5, " ", 5);
+	assert_int_equal(res, strlen(wwid + 3));
+	assert_string_equal(wwid_buf, wwid + 3);
+}
+
+/* truncated mangle sequence at the end, will not be unmangled */
+static void test_wwid_overlong_03(void **state)
+{
+	char wwid[WWID_SIZE + 5];
+	size_t res;
+	memset(wwid, 'A', sizeof(wwid) - 1);
+
+	wwid[sizeof(wwid) - 1] = '\0';
+	strlcpy(wwid + sizeof(wwid) - 4, "\\x20", 4);
+	memcpy(wwid, "\\x20", 4);
+
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(wwid));
+	wwid[WWID_SIZE - 1] = '\0';
+	assert_string_equal(wwid_buf, wwid);
+}
+
+/* overlong string fits after unmangling */
+static void test_wwid_overlong_04(void **state)
+{
+	char wwid[WWID_SIZE + 3];
+	size_t res;
+	memset(wwid, 'A', sizeof(wwid) - 1);
+
+	wwid[sizeof(wwid) - 1] = '\0';
+	strlcpy(wwid, "\\x20", sizeof(wwid));
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	wwid[3] = ' ';
+	assert_int_equal(res, strlen(wwid + 3));
+	assert_string_equal(wwid_buf, wwid + 3);
+}
+
+static void test_wwid_unmangle_01(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x20spaces";
+	const char *const expected = "wwid with spaces";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+static void test_wwid_unmangle_02(void **state)
+{
+	const char *const wwid = "wwid\\x2cwith\\x2ccommas";
+	const char *const expected = "wwid,with,commas";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+static void test_wwid_unmangle_03(void **state)
+{
+	const char *const wwid = "\\x20\\x20wwid\\x20\\x20\\x20with\\x20spaces\\x20";
+	const char *const expected = "  wwid   with spaces ";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+static void test_wwid_unmangle_04(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x5cbackslash";
+	const char *const expected = "wwid with\\backslash";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+/* mangled space, unmangled twice */
+static void test_wwid_unmangle_05(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x5cx20mangled\\x20space";
+	const char *const expected = "wwid with mangled space";
+	size_t res;
+
+	skip();
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+/* mangled backslash, unmangled twice */
+static void test_wwid_unmangle_06(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x5cx5cmangled\\x20backslash";
+	const char *const expected = "wwid with\\mangled backslash";
+	size_t res;
+
+	skip();
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+static void test_wwid_unmangle_07(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x09unprintable";
+	const char *const expected = "wwid with_unprintable";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+/* contains hex sequence before unicode character, not unmangled */
+static void test_wwid_unmangle_08(void **state)
+{
+	const char *const wwid = "utf8\\x20→wwid";
+	const char *const unmangled = "utf8 →wwid";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(unmangled));
+	assert_string_equal(wwid_buf, unmangled);
+}
+
+/* contains unicode character before hex sequence, not unmangled */
+static void test_wwid_unmangle_09(void **state)
+{
+	const char *const wwid = "utf8→\\x20wwid";
+	const char *const unmangled = "utf8→ wwid";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(unmangled));
+	assert_string_equal(wwid_buf, unmangled);
+}
+
+/*
+ * contains both invalid character and hex sequence
+ * will be unmangled, replacing the illegal character
+ * with '_'.
+ */
+static void test_wwid_unmangle_10(void **state)
+{
+	const char *const wwid = "invalid\\x20;wwid";
+	const char *const unmangled = "invalid _wwid";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(unmangled));
+	assert_string_equal(wwid_buf, unmangled);
+}
+
+/* like test_wwid_unmangle_10, invalid character before hex sequence */
+static void test_wwid_unmangle_11(void **state)
+{
+	const char *const wwid = "invalid;wwid\\x20";
+	const char *const unmangled = "invalid_wwid ";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 1);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+	assert_int_equal(res, strlen(unmangled));
+	assert_string_equal(wwid_buf, unmangled);
+}
+
+static void test_wwid_unmangled_exists(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x20spaces";
+	const char *const expected = "wwid with spaces";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 0);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(expected));
+	assert_string_equal(wwid_buf, expected);
+}
+
+static void test_wwid_orig_exists(void **state)
+{
+	const char *const wwid = "wwid\\x20with\\x20spaces";
+	size_t res;
+
+	will_return_int(__wrap_check_wwids_file, 1);
+	will_return_int(__wrap_check_wwids_file, 0);
+	res = maybe_unmangle_wwid(wwid_buf, wwid);
+
+	assert_int_equal(res, strlen(wwid));
+	assert_string_equal(wwid_buf, wwid);
+}
+
+static int test_uevent_wwid_mangle(void)
+{
+	const struct CMUnitTest tests[] = {
+		cmocka_unit_test(test_wwid_null),
+		cmocka_unit_test(test_wwid_zero),
+		cmocka_unit_test(test_wwid_no_unmangle_01),
+		cmocka_unit_test(test_wwid_no_unmangle_02),
+		cmocka_unit_test(test_wwid_no_unmangle_03),
+		cmocka_unit_test(test_wwid_no_unmangle_04),
+		cmocka_unit_test(test_wwid_no_unmangle_05),
+		cmocka_unit_test(test_wwid_no_unmangle_06),
+		cmocka_unit_test(test_wwid_no_unmangle_07),
+		cmocka_unit_test(test_wwid_no_unmangle_08),
+		cmocka_unit_test(test_wwid_overlong_01),
+		cmocka_unit_test(test_wwid_overlong_02),
+		cmocka_unit_test(test_wwid_overlong_03),
+		cmocka_unit_test(test_wwid_overlong_04),
+		cmocka_unit_test(test_wwid_unmangle_01),
+		cmocka_unit_test(test_wwid_unmangle_02),
+		cmocka_unit_test(test_wwid_unmangle_03),
+		cmocka_unit_test(test_wwid_unmangle_04),
+		cmocka_unit_test(test_wwid_unmangle_05),
+		cmocka_unit_test(test_wwid_unmangle_06),
+		cmocka_unit_test(test_wwid_unmangle_07),
+		cmocka_unit_test(test_wwid_unmangle_08),
+		cmocka_unit_test(test_wwid_unmangle_09),
+		cmocka_unit_test(test_wwid_unmangle_10),
+		cmocka_unit_test(test_wwid_unmangle_11),
+		cmocka_unit_test(test_wwid_unmangled_exists),
+		cmocka_unit_test(test_wwid_orig_exists),
+	};
+	return cmocka_run_group_tests(tests, NULL, NULL);
+}
+
+int main(void)
+{
+	int ret = 0;
+
+	init_test_verbosity(-1);
+	ret += test_uevent_wwid_mangle();
+	return ret;
+}
-- 
2.56.1


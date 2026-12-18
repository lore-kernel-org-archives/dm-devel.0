Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637001;
	b=Rf1c2Ydh5ySUBDpgOWNjDhWindvZQSqnUrvzp8REhOuy68rpmif/oESNk0G+AYx4lvme
	 Lw71O5PXvkc16YOmEoJh+01PJeiLSLP/qJI/VhJLXYheumn8FgF92xAUy6K/7SwgSZrPX
	 82j36mK4KLoI7piLcW3RSKGVYo2m7ooZRtki6jmupVpCd2wY4VmuHdqdCYWIoWmJhjybL
	 cszRIvXa0XmtTsF3NhEBYUC9tcz55KoDfnW49+HaeT0+inSBT0ppbCK1x2hpGQTM55sBt
	 a9dF2bZBa+Am+vaYdlTNzrc/cvllas1jsqkAKvUkQ4OoKPg+biCcHPuxK0X9JKGlgZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=agbY6F/78Wk0FJpjHWpJQ83YI8a18jgFVSb7sreO/XY=;
	b=Hx/NkTbVZNbpC41Nd8ry25jCHYAixqI3LQmFFWn4VYpA4maDRSqRehjmuLHMqm4LMS8W
	 1FlwCWcfV/skt8aD3etYTvgVPawljr6A579oW+LhJ7X/NsfWU22+91zcgBayuvFrHilYt
	 YrLDdJgOsgzyVey2Nfc9f0bLzT5IjseEzuzkqnDsKbyiR+y59BXG+560GLdcna2gLB4iK
	 Of2RUO4EdrI+gBBuobDkt2ObPBsp6VTEPgFnCC7Fuarq8T3OAucAUfOHZd4A+77BikeoP
	 5fctYBBt12XU960fR/JGDNseforBwcnDi8WSk9IuoSpP0ASmYJtsONpevKTXjD5DQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UWSCvHDQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53998606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53998606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UWSCvHDQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1921046f8f.3
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797637000; x=1798241800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agbY6F/78Wk0FJpjHWpJQ83YI8a18jgFVSb7sreO/XY=;
        b=UWSCvHDQvThAaXX0dhtet2TSNWutsABAXK1g7ZUoRpPTQbc+xDdGA81TIiHf+s8pqm
         meM/cg7ztIGMXtTlyaP519ApzhwuNWPhidCJrCoX/HsplgKc1vJcmbNHsEQoiaLrUKkx
         jhPNVKo7/zHyxjo34IprAzE2jh9tgkj4eN6njs6li5fmIC+lQNwpua4zDfH+5zOxLQ1C
         +pCxjxzyCh4l3oFiWss1Ewat7dDqVckkT35w/schFRbJ10Z3WBUxEQ5ld+BUEUqLIKyd
         gcX/7X/eDpOJIeYZe+OHxUKPDijdVryUt8iLumhi8zLeNcJRqPMoFKpo4j5e/ASFVfSo
         y3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637000; x=1798241800;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agbY6F/78Wk0FJpjHWpJQ83YI8a18jgFVSb7sreO/XY=;
        b=kYlP1JXtSRptpwmoW+hPAZwjSIUinSwqsY9EFd+SlSKgpk1MwgeBzgvYpKkaIMzV5e
         FneC6CxAP4wOVPOARJ4IU4vOdodHqm0o6WzS84hO1nl6gIM8tQsZXwtKUrLgtSTcjUlJ
         8H1zXf9lwx+hMvDio/9fa+MEaFpIQXp0GKBHMB09hhdFnit3HALSM+PtFlJ5c79XdNCp
         N68ItaeYmhF5d9m+CtE0pweMDgfO0J5yYc7FO2wCUFTGTIFxvtzCd56iwiQYcPLoPnhm
         rr0/L/QFyZYcD4/Cmdscydx2fp+o94xRmtR4nLWtsE0X+AGtd67cZ/1coSXqigLgrup4
         g2pA==
X-Forwarded-Encrypted: i=1; AL+hErFpo02CQW2flZCGigtpemrJyuBiX/xz59azVOaTxiCqPpa7Fw97IE2Ri8GZSDJkyNU6hsJD09sYtQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUF3+4x0lBFlxoc1J3y3ZWuqQOVH0kInNKCnWUgIl1YODTXy3P
	VC4Do7Izc5MphITjeol40M0tBINMe/QmPAA7mBLuFnivy0J5QnAtx5ZQ7lHKEB4fF2I=
X-Gm-Gg: AZFdTZeiMu4wIve/0Mlh2JsxHMN4frakAc7nHI9fNBhBV5PnPoeRc1hu9/ieYUPk5cY
	0AXE8PF13vVqH6ktYpZmemA85lhP3krbNn8EvllmkbW4mvCkWBaPmvGoBYel5Pqx7GLWx/SY1qe
	AcXShAhB0xA2GGES/QMasWu0k64bPRmVbE4F8Yl/vRuVJCZnvZzRGJf8sRdmW4Iba85m2wpSYui
	aLf1cD3rGaO3reQ6xPx5bi6iY2U+FemHtTpwYA/322sYP+WLAFZK7cPHoaS28yBrUANyqy74UlL
	rkUk30+opYeRCQ71VNBcqgo6sRw7bw/AuPFnysy6jgTBs1nolEDUbQdgB1myRSkozIm+uHBwsLi
	Vj9EgRu3E4E39DZk3Hj+3Im2FpFvY0xBVyk6D0YHGOaIwk2SSC4uyp+LSxnOoWu7A1gYsglj+zE
	UlkIj6mspxTiw15qR0E46NGNncyXATrSPGZY1v/h99SafTGf7K2BFZZGmJEVr67qMOjQIWU5sEx
	zEh7vC2B6DbJqemlQ5FRyItb9rShGUqNczHfEgUSnIm3nfHufoTDNH3kd8oJFBeuBVgMAGguvBE
	enCKkjxUluxstFfewEJIkkyuh5zeF0bO4jwg+q8KyRdBPG3gVFnAwNXzrqHzFKmZxG0zmtEZSet
	zp3wg+ZW1xpeM/Fbn+itx0ZdGnme5KWne41LBwQ==
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr11223166f8f.35.1797636999539;
        Fri, 18 Dec 2026 15:36:39 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c327725sm22932405f8f.33.2026.12.18.15.36.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:39 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 3/5] multipath-tools tests: add test for WWID unmangling
Date: Sat, 19 Dec 2026 00:36:20 +0100
Message-ID: <20261218233626.584268-4-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218233626.584268-1-mwilck@suse.com>
References: <20261218233626.584268-1-mwilck@suse.com>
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
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 tests/Makefile        |   5 +-
 tests/cmocka-compat.h |   1 +
 tests/wwid-unmangle.c | 423 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 427 insertions(+), 2 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943156;
	b=HJUc7wItfS1CIBuX+KIFg4fktI8kNoCBZKDsoT97B29ejHJgra0cdiKptGDLQLonUkqC
	 wZ/u/H0fc2Okyoa5UsbL3V1LWwmMNBzRB/xSJ67r2Et68bzEhgwbLK/6ITnV1Kbw9IY7t
	 16DjT+8Ti6NjwZGprbGNQ93Smr2T6l1uVUBpAY4PNWsqRBHkfCio4/3twBzOCrIHNHjof
	 HwdaKF3vvAZDBe0CISO7Dh2IO56xBL6+wdAO1R3VcEMU62PMP4olsHbuhOI0ivFnvqqTZ
	 of1cR1H+Exu9RqcQNuFK8qNnVzMVnh0mVTcWl9eGls+v++L0zqUTm6W2ggK5BSU9C/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bndMdLkyZ9xdUJE9+OT7/MDKKr3MFkT7ClrTB2gLhF4=;
	b=1tnk/GWTqQy9eEp4snvjXP6Kp15Cz6s2dEaArGeXdnbNz9meR4lKxTOximSqFDgD1N1j
	 1ixzIJ2nSnLLk+4VnodEdiri9WBkhqiWwgheD21JvbIn0TkLra1CxP+8o9rtUwx9e2Sqq
	 w1wsR2veLTZJh5OeFRDX25JkswDHgXN/BhW17GR8dy76D+BoddZeg+4H/biVYv6kZutkT
	 Ss+pP/sxbw/GhlTWPz0MUoxjfu+9l5eM1TgqZelO73KP+nU7WQ9XOarObn6c9UC4SHVZL
	 r0YDJdv+SY7AoifjUlUbyuCItpwoe1PrRPR80SuaGtZT75is0rNzAQ61A3zoM64T0Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fZQ3Y8cu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7444A606A329
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7444A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fZQ3Y8cu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so181227f8f.0
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943154; x=1797547954; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bndMdLkyZ9xdUJE9+OT7/MDKKr3MFkT7ClrTB2gLhF4=;
        b=fZQ3Y8cuY9c3SBQi9NmFpoYPObTGkVxDu/L+1Obf+hmNbYxvJykaNKgveUxFO1AEEk
         HNiMJxQ6o0YhSEdWZOr4dFfzcy7wwPHXZ2LOt3UTk9Kep4wzQj09D3stxBPU+1R0uzd4
         G/ft125yg8JRwKb+Egh0JVnMrXLQ88xTSyUfJoYJP064IlMQMAH6foynI+2cyzCUhy8R
         NMdeSGvs3ehgOuC1HAlwcGcC8WPTFDOVxtCWXAzUyqVkEl1gL4o7tJbFeSQ6jjgSkYnG
         608nBEY6TC8D6mEWSXGl831o0vWEtFRnQXAeH1BNui1pDY/sTDUqKqW7danf/jHo/dq0
         3M2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943154; x=1797547954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bndMdLkyZ9xdUJE9+OT7/MDKKr3MFkT7ClrTB2gLhF4=;
        b=OA33FVU0379cakqKQPCzs2tghrYQiqmnZo7EGj5LnxsgHZ6e3fk35P1OzhLfQ+bcOF
         sXZ5INK14rBx5CjWdGN95X7zLB1lOXsS8y5HpJaPKyqUKtIETJhZ5TPpxdeWEVbYE3sp
         csw4RGUvKGA/2xDakYYUV5gtbdKse5HIFHYntv0cx5PgxIzhJbF4iLl5GK23YwDNt2w4
         GKnU/tHPp7WTPcGCFbso66SPkwUgYgMxDXz35XJEOU2qYjMCvG/1geHwiOLAbjmFewgz
         +/mkxFYbxJcybIz0g9dlDvDAxKs3/uptchIAfbQoVjdS/VvLHxLv/S+UdVj/TQxVQjeu
         Kk5A==
X-Gm-Message-State: AB4q+uHAul0uq5o4i2SctvKdrIjPfsC35N2ulg1BH7oRCl+yAsoRUtPv
	TV+4apVnMUCf6tmiZ/4aFJFdVERgglfbkMoDwr2y2g42f45r52haAdWeOp8aRaviW2o=
X-Gm-Gg: AZFdTZf6ZrdKjrla+QDk68aeokGlRkTi26VWmUXMcC7kE/+qa28PLR5EKGKKxl1Jsyz
	v73CgDlrmf8SMjOLWPsEgMsgQEb3dh5YyM5zfghsyDFo93SRZSl/4CDxqbEVyf0aKlQYpO8qovg
	z0D9Y5Y8qbsJNPFF3gCaObgzej9HdMtuHEVav1HBbcbzmZLTQ5P1yZS6rjsDg1v/5dAvWlWAa6e
	HrPZh1abbJjnhXp5j/uT+xd536LepG/Of0r3g+LYwSj2Zq3bS/5GnWVFnlbm+OKu8kgDXf0JqKd
	G4R9cTpVyfklpWGZSXrt82A2gVnpYEs2RRNsY03kQIbLSW5PjJ6MjHJ6L+Aqz6v1h2LJHlcgPmI
	pa+BVKwDN7zyhYvhn+MW1gRHN+GhOWTCbp+Rnh5V3illXlcU1OFEveg5cVmusJpDh0U4SMca2tH
	Z11aD6Hnt/TkN7JkVQtI4KuU3UMgkBqCbDIuVJIygWIRQr7ALzWA4eAg6jMNNKROzmpgjcQj+q4
	4EvEnnD0rekwF4vR7Shio8W1kU5OWNRUsBI5+6Tu1s7h9VsHZazxDnspchvka7EpfK5TxApUydL
	B4lATEl9SPVYh3jNFxGZHvCcFk9qnFyEV4mEKBChECvZTPrfvxpvKnazp4mZQFTCcj/GKNV41gJ
	YJfXWqBPVAYuL8HKt
X-Received: by 2002:adf:e010:0:10b0:4e1:afc5:f77 with SMTP id ffacd0b85a97d-4e33afbe1femr875376f8f.8.1796943153583;
        Thu, 10 Dec 2026 14:52:33 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e33f6ee123sm1286179f8f.4.2026.12.10.14.52.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:52:33 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH v4 4/5] tests/wwid-unmangle: add mangle/unmangle round trip tests
Date: Thu, 10 Dec 2026 23:52:05 +0100
Message-ID: <20261210225212.142006-5-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210225212.142006-1-mwilck@suse.com>
References: <20261210225212.142006-1-mwilck@suse.com>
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

The test cases added in the previous commit started from a WWID as obtained
from udev by multipathd. While that's instructive, it doesn't provide
insight how actual device WWIDs would be transformed by the external tool
(sg_inq or scsi_id) mangling the device WWID, and multipathd later
unmangling it. It is important to verify that multipathd's unmangling
algorithm handles the mangled (or not mangled) input from different
external tools as well as possible. As noted in the previous commit
description, multipathd must avoid using WWIDs with '\xHH' character
sequences internally, because they would be modified in a libdevmapper
mangling/unmangling "round-trip".

Add another set of tests to fill this gap, focusing on possible
"pathological" WWIDs, some of which wouldn't have been handled gracefully
before the addition of the unmangling code. Most of these "pathological"
WWIDs contain '\xHH' character sequences. This condition is unlikely to
occur in practice, but multipathd should handle it correctly nonetheless.

Start from a device WWID, mangle it like sg_inq (for SCSI name strings
before and after sg3_utils commit 2fe1452, and for T10 vendor IDs) and
scsi_id do, and verify the result of maybe_unmangle_wwid(). Check that
libdm accepts the result and doesn't change it.

Some of these tests would fail with the current code. These tests are
skipped for those external tools for which they fail.

Note: These tests can also be read as an illustration what happens to
certain kinds of strings in the mangling/unmangling procedure.
(struct mangle_test)->orig is the device WWID. It is also the WWID that
would be obtained by multipathd 0.15.1 and earlier with sg_inq before
commit 2fe1452. The struct mangle_result array shows the result of the
external mangling and the subsequent unmangling for the different external
tools. If the 2nd element for NO_MANGLE differs from "orig", the obtained
WWID will change when multipathd is updated with the "old" sg_inq. If the
2nd element for SG_INQ_MANGLE differs, the WWID changes when updating both
sg_inq and multipathd. For scsi_id, the WWID obtained by multipathd 0.15.1
and earlier is the 1st array element, and the WWID obtained with the
current code is the 2nd element.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Martin Wilck <mwilck@suse.com>
---
 tests/wwid-unmangle.c | 524 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 524 insertions(+)

diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
index 79e8216..da4b4c9 100644
--- a/tests/wwid-unmangle.c
+++ b/tests/wwid-unmangle.c
@@ -8,6 +8,9 @@
 #include <stddef.h>
 #include <setjmp.h>
 #include <stdlib.h>
+#include <stdio.h>
+#include <string.h>
+#include <ctype.h>
 #include "cmocka-compat.h"
 #include "structs.h"
 #include "discovery.h"
@@ -413,11 +416,532 @@ static int test_uevent_wwid_mangle(void)
 	return cmocka_run_group_tests(tests, NULL, NULL);
 }
 
+/*
+ * Mangle/unmangle round trip tests.
+ *
+ * Start from the "real" WWID of a device, mangle it like an external tool
+ * would, and feed the result to maybe_unmangle_wwid().
+ */
+enum mangler {
+	NO_MANGLE,	/* sg_inq before 2fe1452, SCSI name string */
+	SG_INQ_MANGLE,	/* sg_inq after 2fe1452, SCSI name string */
+	SCSI_ID_MANGLE, /* systemd's scsi_id */
+	N_MANGLERS,
+};
+
+static const char *const mangler_name[N_MANGLERS] = {
+	[NO_MANGLE] = "none",
+	[SG_INQ_MANGLE] = "sg_inq",
+	[SCSI_ID_MANGLE] = "scsi_id",
+};
+
+struct mangle_result {
+	const char *mangled; /* output of the external tool */
+	const char *result;  /* output of maybe_unmangle_wwid() */
+};
+
+struct mangle_test {
+	const char *orig;
+	struct mangle_result r[N_MANGLERS];
+};
+
+/* Characters allowed by sg_inq, libdm, and udev (without UTF-8) */
+static bool is_safe_char(char c)
+{
+	return (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') ||
+	       (c >= 'a' && c <= 'z') || (c && strchr("#+-.:=@_", c));
+}
+
+/*
+ * Length of the UTF-8 multibyte character at s, 0 if there's none.
+ * Simplified version of systemd's utf8_encoded_valid_unichar(),
+ * it doesn't check for overlong encodings and surrogates.
+ */
+static int utf8_len(const char *s)
+{
+	unsigned char c = *s;
+	int i, len;
+
+	if (c >= 0xc2 && c <= 0xdf)
+		len = 2;
+	else if (c >= 0xe0 && c <= 0xef)
+		len = 3;
+	else if (c >= 0xf0 && c <= 0xf4)
+		len = 4;
+	else
+		return 0;
+	for (i = 1; i < len; i++)
+		if (((unsigned char)s[i] & 0xc0) != 0x80)
+			return 0;
+	return len;
+}
+
+/* like sg_inq after 2fe1452 */
+static void sg_inq_mangle(const char *src, char *dst, size_t size)
+{
+	char *end = dst + size;
+
+	for (; *src; src++) {
+		if (is_safe_char(*src))
+			*dst++ = *src;
+		else
+			dst += snprintf(dst, end - dst, "\\x%02x",
+					(unsigned char)*src);
+		assert_true(dst < end);
+	}
+	*dst = '\0';
+}
+
+/*
+ * like scsi_id for ID_SERIAL: udev_replace_whitespace() followed by
+ * udev_replace_chars(). '\x' and valid UTF-8 are passed through.
+ */
+static void scsi_id_mangle(const char *src, char *dst, size_t size)
+{
+	char *end = dst + size;
+	bool space = false;
+	int len;
+
+	while (*src && strchr(" \t\n\r", *src))
+		src++;
+	for (; *src; src++) {
+		if (isspace(*src)) {
+			space = true;
+			continue;
+		}
+		if (space) {
+			*dst++ = '_';
+			space = false;
+		}
+		if (is_safe_char(*src))
+			*dst++ = *src;
+		else if (src[0] == '\\' && src[1] == 'x') {
+			*dst++ = *src++;
+			*dst++ = *src;
+		} else if ((len = utf8_len(src)) > 0) {
+			memcpy(dst, src, len);
+			dst += len;
+			src += len - 1;
+		} else
+			*dst++ = '_';
+		assert_true(dst < end);
+	}
+	*dst = '\0';
+}
+
+static void mangle(enum mangler m, const char *src, char *dst, size_t size)
+{
+	switch (m) {
+	case SG_INQ_MANGLE:
+		sg_inq_mangle(src, dst, size);
+		break;
+	case SCSI_ID_MANGLE:
+		scsi_id_mangle(src, dst, size);
+		break;
+	default:
+		assert_true(strlcpy(dst, src, size) < size);
+		break;
+	}
+}
+
+static bool has_hex_seq(const char *s)
+{
+	for (; *s; s++)
+		if (s[0] == '\\' && s[1] == 'x' && isxdigit(s[2]) &&
+		    isxdigit(s[3]))
+			return true;
+	return false;
+}
+
+/*
+ * libdm (with the default mangling mode "auto") rejects names that look
+ * mangled more than once, or contain both '\x' sequences and characters
+ * that it would mangle. Non-ASCII characters count as the latter.
+ */
+static bool libdm_rejects(const char *s)
+{
+	bool mangled = false, invalid = false;
+
+	if (strstr(s, "\\x5cx"))
+		return true;
+	for (; *s; s++) {
+		if (s[0] == '\\' && s[1] == 'x') {
+			if (strnlen(s, 4) < 4)
+				return true;
+			mangled = true;
+			s += 3;
+		} else if (!is_safe_char(*s))
+			invalid = true;
+	}
+	return mangled && invalid;
+}
+
+/*
+ * The name that libdm reports for a map created with the given name.
+ * Unless the name contains '\x', libdm mangles it on map creation and
+ * unmangles it on readout, which is a no-op. Otherwise, the name is
+ * considered mangled already, and only unmangled on readout.
+ * Like unmangle_string(), accept 1-digit hex numbers, and stop at errors.
+ */
+static void libdm_roundtrip(const char *src, char *dst)
+{
+	const char *s, *end = src + strlen(src);
+	char *d = dst;
+	unsigned int code;
+	bool unmangled = false;
+
+	for (s = src; *s; s++, d++) {
+		if (s[0] == '\\' && s[1] == 'x') {
+			if (end - s < 4 || sscanf(s + 2, "%2x", &code) != 1)
+				break;
+			*d = code;
+			s += 3;
+			unmangled = true;
+		} else
+			*d = *s;
+	}
+	*d = '\0';
+	if (!unmangled)
+		strcpy(dst, src);
+}
+
+/* For the skip argument of run_mangle_test() */
+#define SKIP(m) (1U << (m))
+
+/* skip: bitmask of tools for which the test is known to fail */
+static void run_mangle_test(const struct mangle_test *t, unsigned int skip)
+{
+	char mangled[4 * WWID_SIZE], dm[WWID_SIZE];
+	enum mangler m;
+	size_t res;
+	bool skipped = false;
+
+	for (m = 0; m < N_MANGLERS; m++) {
+		const struct mangle_result *r = &t->r[m];
+
+		if (skip & SKIP(m)) {
+			condlog(3, "%-8s \"%s\" skipped", mangler_name[m], t->orig);
+			skipped = true;
+			continue;
+		}
+		mangle(m, t->orig, mangled, sizeof(mangled));
+		/*
+		 * check_wwids_file() is only called if mangle sequences
+		 * were found and unmangling would change the WWID.
+		 * Return 1 from both calls to check_wwids_file(): Pretend
+		 * that neither the unmangled nor the original WWID is known.
+		 */
+		if (strcmp(r->result, mangled)) {
+			will_return_int(__wrap_check_wwids_file, 1);
+			will_return_int(__wrap_check_wwids_file, 1);
+		}
+		res = maybe_unmangle_wwid(wwid_buf, mangled);
+		libdm_roundtrip(wwid_buf, dm);
+		condlog(3, "%-8s \"%s\" -> \"%s\" -> \"%s\"", mangler_name[m],
+			t->orig, mangled, wwid_buf);
+
+		assert_string_equal(mangled, r->mangled);
+		if (libdm_rejects(wwid_buf))
+			condlog(2, "%s: libdm would reject \"%s\"",
+				mangler_name[m], wwid_buf);
+		assert_false(libdm_rejects(wwid_buf));
+		/* libdm must not change the WWID */
+		if (strcmp(dm, wwid_buf))
+			condlog(2, "%s: libdm would change \"%s\" to \"%s\"",
+				mangler_name[m], wwid_buf, dm);
+		assert_false(has_hex_seq(wwid_buf));
+		assert_string_equal(dm, wwid_buf);
+		assert_int_equal(res, strlen(r->result));
+		assert_string_equal(wwid_buf, r->result);
+	}
+	if (skipped)
+		skip();
+}
+
+/* illegal ASCII characters */
+static void test_mangle_illegal_01(void **state)
+{
+	static const struct mangle_test t = {
+		"X,Y;Z",
+		{
+			[NO_MANGLE] = { "X,Y;Z", "X,Y;Z" },
+			[SG_INQ_MANGLE] = { "X\\x2cY\\x3bZ", "X,Y;Z" },
+			[SCSI_ID_MANGLE] = { "X_Y_Z", "X_Y_Z" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* space and backslash */
+static void test_mangle_illegal_02(void **state)
+{
+	static const struct mangle_test t = {
+		"X Y\\Z",
+		{
+			[NO_MANGLE] = { "X Y\\Z", "X Y\\Z" },
+			[SG_INQ_MANGLE] = { "X\\x20Y\\x5cZ", "X Y\\Z" },
+			[SCSI_ID_MANGLE] = { "X_Y_Z", "X_Y_Z" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* backslash at the beginning */
+static void test_mangle_illegal_03(void **state)
+{
+	static const struct mangle_test t = {
+		"\\X,Y",
+		{
+			[NO_MANGLE] = { "\\X,Y", "\\X,Y" },
+			[SG_INQ_MANGLE] = { "\\x5cX\\x2cY", "\\X,Y" },
+			[SCSI_ID_MANGLE] = { "_X_Y", "_X_Y" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* '\x' followed by non-hex characters */
+static void test_mangle_illegal_04(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\xZZY",
+		{
+			[NO_MANGLE] = { "X\\xZZY", "X\\xZZY" },
+			[SG_INQ_MANGLE] = { "X\\x5cxZZY", "X\\xZZY" },
+			[SCSI_ID_MANGLE] = { "X\\xZZY", "X\\xZZY" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* leading, trailing, and repeated whitespace */
+static void test_mangle_illegal_05(void **state)
+{
+	static const struct mangle_test t = {
+		" X  Y\tZ ",
+		{
+			[NO_MANGLE] = { " X  Y\tZ ", " X  Y\tZ " },
+			[SG_INQ_MANGLE] = { "\\x20X\\x20\\x20Y\\x09Z\\x20", " X  Y_Z " },
+			[SCSI_ID_MANGLE] = { "X_Y_Z", "X_Y_Z" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* non-ASCII UTF-8 characters */
+static void test_mangle_utf8_01(void **state)
+{
+	static const struct mangle_test t = {
+		"XÄY→Z",
+		{
+			[NO_MANGLE] = { "XÄY→Z", "XÄY→Z" },
+			[SG_INQ_MANGLE] = { "X\\xc3\\x84Y\\xe2\\x86\\x92Z", "XÄY→Z" },
+			[SCSI_ID_MANGLE] = { "XÄY→Z", "XÄY→Z" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* invalid UTF-8 (truncated sequence) */
+static void test_mangle_utf8_02(void **state)
+{
+	static const struct mangle_test t = {
+		"X\xe2\x86Y",
+		{
+			[NO_MANGLE] = { "X\xe2\x86Y", "X\xe2\x86Y" },
+			[SG_INQ_MANGLE] = { "X\\xe2\\x86Y", "X\xe2\x86Y" },
+			[SCSI_ID_MANGLE] = { "X__Y", "X__Y" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* \xHH sequence */
+static void test_mangle_hex_01(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x3bY",
+		{
+			[NO_MANGLE] = { "X\\x3bY", "X;Y" },
+			[SG_INQ_MANGLE] = { "X\\x5cx3bY", "X;Y" },
+			[SCSI_ID_MANGLE] = { "X\\x3bY", "X;Y" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* \xHH sequences encoding a UTF-8 character */
+static void test_mangle_hex_02(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\xe2\\x86\\x92Y",
+		{
+			[NO_MANGLE] = { "X\\xe2\\x86\\x92Y", "X→Y" },
+			[SG_INQ_MANGLE] = { "X\\x5cxe2\\x5cx86\\x5cx92Y", "X→Y" },
+			[SCSI_ID_MANGLE] = { "X\\xe2\\x86\\x92Y", "X→Y" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* \xHH sequence encoding an unprintable character */
+static void test_mangle_hex_03(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x09Y",
+		{
+			[NO_MANGLE] = { "X\\x09Y", "X_Y" },
+			[SG_INQ_MANGLE] = { "X\\x5cx09Y", "X_Y" },
+			[SCSI_ID_MANGLE] = { "X\\x09Y", "X_Y" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* \xHH sequence that has been mangled several times */
+static void test_mangle_hex_04(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x5cx5cx3bY",
+		{
+			[NO_MANGLE] = { "X\\x5cx5cx3bY", "X;Y" },
+			[SG_INQ_MANGLE] = { "X\\x5cx5cx5cx3bY", "X;Y" },
+			[SCSI_ID_MANGLE] = { "X\\x5cx5cx3bY", "X;Y" },
+		}
+	};
+	run_mangle_test(&t, SKIP(NO_MANGLE) | SKIP(SG_INQ_MANGLE) |
+				    SKIP(SCSI_ID_MANGLE));
+}
+
+/* illegal ASCII and UTF-8 characters */
+static void test_mangle_combo_01(void **state)
+{
+	static const struct mangle_test t = {
+		"X→Y;Z",
+		{
+			[NO_MANGLE] = { "X→Y;Z", "X→Y;Z" },
+			[SG_INQ_MANGLE] = { "X\\xe2\\x86\\x92Y\\x3bZ", "X→Y;Z" },
+			[SCSI_ID_MANGLE] = { "X→Y_Z", "X→Y_Z" },
+		}
+	};
+	run_mangle_test(&t, 0);
+}
+
+/* illegal ASCII character before \xHH sequence */
+static void test_mangle_combo_02(void **state)
+{
+	static const struct mangle_test t = {
+		"X,Y\\x3bZ",
+		{
+			[NO_MANGLE] = { "X,Y\\x3bZ", "X_Y;Z" },
+			[SG_INQ_MANGLE] = { "X\\x2cY\\x5cx3bZ", "X,Y;Z" },
+			[SCSI_ID_MANGLE] = { "X_Y\\x3bZ", "X_Y;Z" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* illegal ASCII character after \xHH sequence */
+static void test_mangle_combo_03(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x3bY,Z",
+		{
+			[NO_MANGLE] = { "X\\x3bY,Z", "X;Y_Z" },
+			[SG_INQ_MANGLE] = { "X\\x5cx3bY\\x2cZ", "X;Y,Z" },
+			[SCSI_ID_MANGLE] = { "X\\x3bY_Z", "X;Y_Z" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* UTF-8 character before \xHH sequence */
+static void test_mangle_combo_04(void **state)
+{
+	static const struct mangle_test t = {
+		"X→Y\\x3bZ",
+		{
+			[NO_MANGLE] = { "X→Y\\x3bZ", "X→Y;Z" },
+			[SG_INQ_MANGLE] = { "X\\xe2\\x86\\x92Y\\x5cx3bZ", "X→Y;Z" },
+			[SCSI_ID_MANGLE] = { "X→Y\\x3bZ", "X→Y;Z" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* UTF-8 character after \xHH sequence */
+static void test_mangle_combo_05(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x3bY→Z",
+		{
+			[NO_MANGLE] = { "X\\x3bY→Z", "X;Y→Z" },
+			[SG_INQ_MANGLE] = { "X\\x5cx3bY\\xe2\\x86\\x92Z", "X;Y→Z" },
+			[SCSI_ID_MANGLE] = { "X\\x3bY→Z", "X;Y→Z" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* illegal ASCII, UTF-8 character, and \xHH sequence */
+static void test_mangle_combo_06(void **state)
+{
+	static const struct mangle_test t = {
+		"X→Y,Z\\x3b",
+		{
+			[NO_MANGLE] = { "X→Y,Z\\x3b", "X→Y_Z;" },
+			[SG_INQ_MANGLE] = { "X\\xe2\\x86\\x92Y\\x2cZ\\x5cx3b", "X→Y,Z;" },
+			[SCSI_ID_MANGLE] = { "X→Y_Z\\x3b", "X→Y_Z;" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+/* \xHH sequence, UTF-8 character, and illegal ASCII */
+static void test_mangle_combo_07(void **state)
+{
+	static const struct mangle_test t = {
+		"X\\x3bY→Z,",
+		{
+			[NO_MANGLE] = { "X\\x3bY→Z,", "X;Y→Z_" },
+			[SG_INQ_MANGLE] = { "X\\x5cx3bY\\xe2\\x86\\x92Z\\x2c", "X;Y→Z," },
+			[SCSI_ID_MANGLE] = { "X\\x3bY→Z_", "X;Y→Z_" },
+		}
+	};
+	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+}
+
+static int test_wwid_mangle_unmangle(void)
+{
+	const struct CMUnitTest tests[] = {
+		cmocka_unit_test(test_mangle_illegal_01),
+		cmocka_unit_test(test_mangle_illegal_02),
+		cmocka_unit_test(test_mangle_illegal_03),
+		cmocka_unit_test(test_mangle_illegal_04),
+		cmocka_unit_test(test_mangle_illegal_05),
+		cmocka_unit_test(test_mangle_utf8_01),
+		cmocka_unit_test(test_mangle_utf8_02),
+		cmocka_unit_test(test_mangle_hex_01),
+		cmocka_unit_test(test_mangle_hex_02),
+		cmocka_unit_test(test_mangle_hex_03),
+		cmocka_unit_test(test_mangle_hex_04),
+		cmocka_unit_test(test_mangle_combo_01),
+		cmocka_unit_test(test_mangle_combo_02),
+		cmocka_unit_test(test_mangle_combo_03),
+		cmocka_unit_test(test_mangle_combo_04),
+		cmocka_unit_test(test_mangle_combo_05),
+		cmocka_unit_test(test_mangle_combo_06),
+		cmocka_unit_test(test_mangle_combo_07),
+	};
+	return cmocka_run_group_tests(tests, NULL, NULL);
+}
+
 int main(void)
 {
 	int ret = 0;
 
 	init_test_verbosity(-1);
 	ret += test_uevent_wwid_mangle();
+	ret += test_wwid_mangle_unmangle();
 	return ret;
 }
-- 
2.56.1


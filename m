Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637004;
	b=AbFy1IDkdMtfzL+Un9IFT7HiKZ1ziPUGTU4B7GjPk2pE6xZ1Mpgs3zhcbzgK/8wRnDyI
	 t9uePBhVpDGSRSPq4Hz+Fn2xXC9Nj7pgOco1hg8Zoj/TI4B9m5Eo5pbVp4mkvxFpjgBQ2
	 R8x1pyNtjH6lyu0bsBeDriHyNOODdwfVd5IO21St28qgtmcyXYK0I0eUFrG8ZAG2btph+
	 7M/3guBI8T/u0jTGhvDtbJQQZ2h+hcIKN1lBasU/K9U9N7ei2CygJ9C8/bNtvSz+/mSNK
	 nMWPQyJVDk0masdHBQ9QNkjhHI3iaES0OyknRwgeyGywaj2TCjh29RzgkuWwtPeFy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGKqtmSN14L2Vnro0YPcojX+AF3+eHK9God72FYKhA0=;
	b=U/9SU6Wc4iYoBmm7kFKcx2QophHTNFBl/ZXPIxUjn4S5809KovupiR0WfZyCr3HIDCMp
	 uxt62WaA1869FIapAHemrJv07Fu8ujeGFjJaAWBFNCyGhEz3ITeVREMcbpRdLde3f6fqY
	 4jMj2Daiy0RcjPT26fk7R8/I9tMLFAWcd5ktayk3BCWuHkkYgmMY81NKYgxnND8BGc87r
	 sZgUOwM21X0sAaX2dBwuwExRRIuyLkmFUl3Lzdf4iywFoYXJi/atS4pxGYe698oI9qXfQ
	 nMQ1kisiWPoXildRkGAfIjdn/5QWvrkjEAg/BWUuLZDhRcnTkWrYcWADo7suABnkTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LNLvY1uS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BA9606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LNLvY1uS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed488691d9so855198f8f.1
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797637002; x=1798241802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KGKqtmSN14L2Vnro0YPcojX+AF3+eHK9God72FYKhA0=;
        b=LNLvY1uSMjdRviiUSVrb5VfwCyJOSKpv+c76RQZFDxIrMO8d7msm9IxHcqzIZ/flSa
         NHCmakdKqzKXxOAqloi+Qw714uVbIuh6nYxTm4pIwXGvyp45ZwwkM/WjnniT8Eip+qCt
         2/nYAIWDM52kukn3HSd5BKU4Ax5yEBZ1Ew0Ifomup1xdLwy8QTixoabhPs9xaBUrg+z/
         t2rqvUtjIjzypJZeNM4w978c31ocNf2DROWqWeejE0chEzxFSew0M4NmtIcSKwOKpq4I
         hSs7NoOMeylGdm818/9eglo1+1FDvj9NihRWnp7KUdlCqpS3n5QSAE+sSu3mPCOPe6Dp
         ZsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637002; x=1798241802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGKqtmSN14L2Vnro0YPcojX+AF3+eHK9God72FYKhA0=;
        b=rxaRuXUVBLGVajWsNIo44FP5Xc9VkMQphoViFJfvIK/fVc3FloQ5U+zzvAiK7dsxd1
         FB27PA/1Z8M9V/6dZL1HqXjYki0kholO6oQevsahX8sa6dTM1m/y43S8MCGYwoogLkSO
         ImAWK9U7cUAKdZp519h+vYbYHfnJxTdklDe0IiCqEw0noeymMn+nnAu8agkPd2BBvppR
         LwMNpZ5/eO8gDjS9trE4Pd5yXgcu9vsuPvZFM4hHfFr5SYDoznBSndJRBaVdkZYYVP6a
         nqVBUyGC8DA5+wt9TcFgIc/zFMOU/QqVG5Ccac9fzoaqqYpn1Q63hlfxjqEixpvfBxjc
         87kQ==
X-Forwarded-Encrypted: i=1; AL+hErGTFIfPkZnh3Q48i1QJCnC5iZx8S77IKWZ3YZOySSR/S+Ps9yYUPnEno4Bp55ufzjAKJcFZn1hnWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+EVHzn+imjmWMd1ijqWYExeZHLgrjR8LFbHBDkRUhz/HQ/kqB
	hS0ccMXyGzIWJHIF+64XNwWaeqDitoqxOtwvKrq7MhhBxQq/e2XK03OMvLL3NCysgpI=
X-Gm-Gg: AZFdTZeB8coOdZskf1ZAbPMLfPfDUjEvhR7fKQyLimmeZHoJL4d5ryZgwFDURaEY87C
	Ge4JeFSGKqWuAZKTdeS9iwUOS/MKy7JZF0Xyx+bOfkrs2aZBITUaLOhzIZNrd+B/toL4wm7Wru6
	4S34C8KS0XmYJTM68MbWGS7hVvf6sByNkfajCXfyBRsu/4147or3pZ6k3aKN/z25ibSLumpATX9
	5kIHoADK7r7vZj7+FFR520Us9zSaMzv12eExa8BW4X4LBu4EI4eoIQIEdrzmFgKhR/kw6cVrCGW
	CyxSHaDKWZ1KyloOrOQnyzoLJ+ainWrBfaxE0QIcoEg1xLxZ4LmrBEIihjZjUTuzJjKspd7l4Jf
	MN/VGD4KqiV/l5hcB3VGc9/U0DIHEIYNK34oZXwVaohaO9hMjSNt9CwQn+6smFKR4mLPCay5UbD
	3asqgGp329k+XxERxBYldqvBWikTsGd8xwWtCKRcQLXlXsKMn+q24qKuEoevkdn2XvHCiN6+4NM
	it7Eb9hxxh0+s+Ax/Ex08Ii/XJ5roBnIyWgFRpHo69u9qeaC47Tby5Tts0wjzv81WJtDKaFJE5r
	ib2jEtvcZI+epNN1iR7bDhYua+pYxDX+9+z7XNmo+bdPiaAjttxiNerhr5J88DXVk6e0ccVRMhR
	a1t2SxRoDKiMeBbZKWo/ZK8OzxjHwNkvBHuh/OA==
X-Received: by 2002:a5d:5d07:0:b0:4ee:39ea:75a9 with SMTP id ffacd0b85a97d-4ee39ea7729mr3757102f8f.20.1797637001793;
        Fri, 18 Dec 2026 15:36:41 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4eb41f07ccdsm17604139f8f.3.2026.12.18.15.36.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:41 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 4/5] tests/wwid-unmangle: add mangle/unmangle round trip tests
Date: Sat, 19 Dec 2026 00:36:21 +0100
Message-ID: <20261218233626.584268-5-mwilck@suse.com>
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
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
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


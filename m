Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943304;
	b=d3GbnHNDipigowKkR6BwLu198VyJb16HbKVGL3Kln3NaXSS6l6cWYKDRMrk9ESGyr736
	 7mFC30+NNsrq3sRUAyZ/5QkmUbC+2lzbbyUE15TmuxJFrhWHYvgYoDl+I1XuXp3EJyai0
	 Br+mSa11rpQmDRHJRkqiV7o6thBjbc/9z70xfMl5Iy04Lo6cCnQi6v3Q0IP6RcgKgptJL
	 H1IUVko+VXAgv6u40rtK7e6WHPBUCyd0myN2pOpq2W1hssGejcl8yAMjuPhYqjYhyvrJk
	 spdBZmACDZ24aH28r9D6dO4zyRlZy+KG+hEpBvI0T/stvznL7tUyxQsc9dO/pUBNBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EeUuc9URfEtDqBm8qJKLbaNLPJ98eLzQWfzvPr+dzSQ=;
	b=TZoIe9SD6DjUUsCkZr+WhFtrllC2tLifvhNVE8uca8yi/KbyIf5AaQ9lbJCy8nmmolPM
	 rs4lC/G992aLbzC0E73/lg64Nep3W1Q7Lft7v8WdRz65vsjM8XwxXihsVmIPUyN1+675M
	 BYzQlXEqpnIKokPzmUBNy8Fm0Ml/+cMybXaoY6KHlWrTwUn4JFzwMEqkTdKlM1+nn91Mz
	 DknpPr8+e7yC+IQLm6fE+8BPieZyS04uGDRJEKzHgEEyDwLKv6unRYWjvavST9xvKNEAi
	 Jykjeovrspp2Q6lHCdfZVegb6KGm+gdmRjokP8+PwLxNHP+6nEDwFk1677MsVGyhMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C0EPZhNz;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A0F606A31D
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C0EPZhNz
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc20334795so1175045e9.3
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943303; x=1797548103; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeUuc9URfEtDqBm8qJKLbaNLPJ98eLzQWfzvPr+dzSQ=;
        b=C0EPZhNz07418Zgd6dHAm6ERRx9ZvTWHLLyiNb4NzV4VHXXuo7wDIWxsShLwRjUUVu
         egHlvslv2zAlqL4h5lPMZOCpCER+3HY1r91oPuMdvtIJPxw/3nKB0Pq4/lIBKAXlh1vf
         mxpS2z6Hp++0St0K18lkn3PnwMOIvxfg1Kfiy/7ox624d1mu26kjIr7IuUgv2iduqqzg
         kzChpAxDjsXfEfUeAZ3Q4e3yELQwiGkFBmrTa2OTpqcFWwEk9QNNPGFkLp5yMDSKaDxh
         BNpvYBitk5X/2+yP5apwCVymIqzKlIHkl3t9rtkY1lBo4qggn/V15dkzJ1n3gmktEhAS
         C2hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943303; x=1797548103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeUuc9URfEtDqBm8qJKLbaNLPJ98eLzQWfzvPr+dzSQ=;
        b=NeRMyDe92ekI9n87lGQ4IFvtwolQms61x0md2SmiSz5I62DmuCeBhCRo6/lMoXjVAc
         qcdnTGJDOJ0XZG7IgkP7mZu3mekjKJl4pf/dRnTTXX0kNKIULyDF8zgf2lHqMZT5Iw53
         2kQ7TsNS8PqcdBuDlBCCIBz7wD5B+OcDQ5HGHPlryZdpQ0C1Vo55F7GRZhAhqj+mZPOH
         eqi0Jq6xrxgkn036NGPiFb2GxuMp2aLv3Kqx3kbGH0RImiX/e8Gzs6RuGoHbf9mdP2o1
         uAdtdTOip8RTMwpzkoPdwbmjTrvSIXbHnu8CHyjx3OIBWokKzFOP/E+uiUlNprbP4e71
         3kSg==
X-Gm-Message-State: APuU4Z8PmbtomZmJdJLOsZ575TboTHg0H7wZA1BqUoSwAcMFDvK/AOou
	8byCny76fKtKoNzRFmYFDzLKfFu7ueARH/B16I2/HtyNNPbySeri+Y5+W3eTPxssZ50=
X-Gm-Gg: AZFdTZcZ9FkHguhlzonEZZRX7dYmyCD+cB2fz9z0LYEp0V8LAkUEZCkTWZ+u9OBLDpE
	M8Chw3/+x9qLjOFeqIg1skvRl7bjTmzwwvGmVVU6QtEhi6a61iZKtt6amXhn2akMJjGur5V65K9
	vSB+8zDjWH/lqtqkdwN+pR+YlN1hjrfWUbFA71/n+m8evj0jhpBFEnKuoZTZG6xZjgza7sa7E32
	YebV9WzFmrbhwI6YyTsZR/h1tSvUP11grdlk0gDc5Wnln8j4G+8bKPQGaMB6KV3h3fNYxd8AREb
	YRoWS/asZWUN5fDM4ldSpOXf37x0f7eXESlsdSfuIk87Rdvj2mOg1K6cx0sUOjFKtqDlZRJ5MjX
	HzQgCIOH2T2dhNqndg1L3TTMzy9IBLvGYNB/fMFpSk+ORw3ayoOlmB0avDpr8ZZNqZ0bc7SLYBA
	8/3PBzCF0g2+XelSIXourPkxKjOxZy97hGr/G8OMhziNpHhn1/gUL6LSKpVncbLmqMnROrXZ7Qy
	gITinGmcN024ULUL5UBU3Rb5tADbR1BknvzcEg+pth7Pi1ps88bjfsaasc6majPPGhtOTFCfXZ2
	I+GU+4G6m88x2ekuzxc6bogN7fL/gZ3VWtIqZwGUd8Fwk++J+jPTRaPxzwvTftbwS68xy4CrhF1
	IwtaNBTHkCnwextlQ
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr13739145e9.2.1796943302417;
        Thu, 10 Dec 2026 14:55:02 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3430b8883sm1207581f8f.56.2026.12.10.14.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:55:01 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
Date: Thu, 10 Dec 2026 23:54:52 +0100
Message-ID: <20261210225456.142668-3-mwilck@suse.com>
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
Content-Transfer-Encoding: 8bit

Recent vulnerability reports have modified the output of sg_inq for
the the WWID in the udev property ID_SERIAL of certain devices [1], for
cases in which the device-provided WWID contains characters that are not
allowed in device nodes, such as comma or semicolon.

This causes 2 problems for multipath-tools:

1) The WWID is now different than before, and doesn't match existing
entries in /etc/multipath/wwids and /etc/multipath/bindings. This can
cause multipath maps not to be assembled at all, in particular if
"find_multipaths strict" is set multipath.conf, or alias mismatches.

2) In certain situations, multipath or multipathd determine the WWID from
the map (DM_UUID) and not from the path. This happens e.g. when an "add"
uevent is recevied for a map that has no known paths, or when "multipath
-U" is run from udev rules. libdevmapper automatically "mangles" device
UUIDs when it creates maps in order to avoid issues with illegal characters
in device nodes or udev symlinks. When it reads the WWIDs back, it
"unmangles" these strings by default, meaning that a WWID that actually
contains a mangled sequence such as `\x2c` will be returned with this
sequence replaced by a comma [2]. This can cause mismatches between map and
path WWID, with the effect that multipath or multipathd fail and remove the
paths from the map. This happens for every path, making the map unusable.

Problem 2) could be fixed by explicitly requesting the unmangled
device-mapper UUID from device-mapper when gathering information about a
map. But this leaves problem 1). Asking libdevmapper not to mangle names
during device creation is another possibility, but it causes issues with
udev symlink names etc. elsewhere, which we should strictly avoid.

Instead, solve the issue by unmangling WWIDs in libmultipath. This comes
with another problem: in libmultipath, we don't know for sure whether or
not given WWID had been mangled by by udev or similar tools like scsi_id or
sg_inq. We just query the ID_SERIAL udev property, which is set by udev
rules from device properties, some of which (like T10 vendor ID and SCSI
name string) are mangled by udev, and some not (like NAA designators). Both
`uid_attribute` and the udev rules can be customized by users, aggravating
the problem. Unmangling a WWID that hadn't been mangled in the first place
causes other issues, and while highly unusual, it is not forbidden that
e.g. the physical model ID contain `\xHH` character sequences.

This patch therefore adopts a multi-stage approach, using heuristics to
figure out how to handle a given WWID. The following principles are important:

a) libdevmapper refuses WWIDs that contain both disallowed characters
(basically everthing except alphanumeric and a few special characters) and
"mangled" hex-sequences of the form '\xHH', which it would apply itself to
mangle such disallowed characters. This kind of "mixed" WWID needs to be
avoided.

b) libdevmapper mangles WWIDs by translating disallowed characters to
'\xHH' sequences when communicating with the kernel, and unmangles these
names again when it provides the data back to callers. This "round-trip"
must leave the WWID unchanged. If the WWID used by multipathd contains a
'\xHH' sequence, the "round-trip" will replace it by the unmangled
sequence, violating invariance and causing problem 2) above. Therefore
WWIDs containing '\xHH' must be avoided.

c) A change of mangling algorithm in udev (e.g. update of sg_inq to a
version including commit 2fe1452) can cause a different WWID to be
obtained from udev. That may cause problem 1) above. With a) and b)
ensured, multipathd should try to find a matching WWID.

d) SCSI name strings can be any valid UTF-8 string. In particular they can
include '\xHH' sequences natively, which can confuse the algorithm. This
should be handled as gracefully as possible.

This leads to the following algorithm:

1. If the WWID contains a forbidden character, it can't be mangled by sg_inq,
use the original WWID. Unlike libdevmapper, non-ASCII UTF-8
characters (with bit 7 set) are not treated as forbidden. Rejecting these
characters would break the name-mangling of scsi_id.

1a. (special case of 1.) if the WWID contains a sequence '\x..' where '\x'
is not followed by a valid 2-digit hex number, use the original (note: this
is a pathological case, the resulting WWID will be rejected by libdevmapper).

1b. (special case of 1.) if it contains forbidden characters _and_ valid
'\xHH' sequences, it will be rejected by libdm. In this case, replace the
forbidden characters with '_', and use the unmangled WWID.

2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use original.

3. If the unmangled WWID is known in the WWIDs file, use it.

4. If the original WWID is known in the WWIDs file, use it.

5. If in doubt, use the unmangled WWID (after 3. we know that it contains a
'\xHH' sequence).

IOW, option 5) is applied when a WWID is encountered that contains no
forbidden characters and at least one `\xHH` sequence, and which doesn't
appear in the WWIDs file in either unmangled or not-unmangled form. This
can still be wrong in unusual circumstances, but as the WWID appears
to be new, it shouldn't cause disruption as in case 2) above.

The unmangled WWID can contain characters which are not in udev's
whitelist. This patch again "mangles" only unprintable characters to `_`,
in order to avoid issues with symlink names. Whether or not that's correct
is debatable, but as it occurs before map creation, it's unlikely to cause
problems. In accordance with systemd code, multi-byte unicode (UTF-8)
characters are not mangled.

[1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance for SCSI
name string and ATA fields (github: PR #83); Apply udev-conforming
character encoding to VPD 0x83 designator type 8 (SCSI name string) and the
T10 vendor ID ATA subfield, matching the encoding already used by
designator types 0 and 1 since commit 4d770f1")

[2] See e.g. the documentation for the --manglename option in dmsetup(8).

Signed-off-by: Martin Wilck <mwilck@suse.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 libmultipath/discovery.c | 135 +++++++++++++++++++++++++++++++++++++--
 libmultipath/discovery.h |   1 +
 2 files changed, 132 insertions(+), 4 deletions(-)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index 344da19..d09db25 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -37,6 +37,7 @@
 #include "print.h"
 #include "strbuf.h"
 #include "pgpolicies.h"
+#include "wwids.h"
 
 #define VPD_BUFLEN 4096
 
@@ -45,6 +46,133 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {
 	[VPD_VP_HP3PAR]	= { 0xc0, "hp3par" },
 };
 
+/* from libdm/libdm-common.c; license: LGPL-2.1-only */
+static bool _is_whitelisted_char(char c)
+{
+	/*
+	 * Actually, DM supports any character in a device name.
+	 * This whitelist is just for proper integration with udev.
+	 */
+	if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') ||
+	    (c >= 'a' && c <= 'z') || strchr("#+-.:=@_", c) != NULL || (c & 0x80))
+		return true;
+
+	return false;
+}
+
+/*
+ * If s points to a valid mangle sequence "\xHH", return the value of HH,
+ * otherwise -1. end points to the terminating NUL of the string.
+ * udev mangling always outputs 2-digit hex numbers.
+ */
+static int parse_mangle_seq(const char *s, const char *end)
+{
+	char hex[3];
+
+	if (s + 4 > end || s[0] != '\\' || s[1] != 'x' ||
+	    sscanf(s + 2, "%2[A-Fa-f0-9]", hex) != 1 || strlen(hex) != 2)
+		return -1;
+	return strtol(hex, NULL, 16);
+}
+
+/* Allow non-ascii unicode, but avoid non-printable characters */
+static char unmangled_char(int c)
+{
+	return (c & 0x80) || isprint(c) ? c : '_';
+}
+
+size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
+{
+	char buf[WWID_SIZE], *dst;
+	const char *src, *end;
+	bool mangled = false, invalid = false, bad = false;
+	bool keep_invalid = true;
+	size_t rc;
+
+	if (!wwid) {
+		*new_wwid = '\0';
+		return 0;
+	}
+
+	/* the length of the string might be > WWID_SIZE - 1 */
+	end = wwid + strlen(wwid);
+	/*
+	 * A correctly mangled string doesn't contain invalid characters.
+	 * In particular, if the original string contained `\xXY`, it will
+	 * itself be mangled to '\x5cxXY`.
+	 */
+	/* clang-format off */
+repeat:
+	for (src = wwid, dst = buf;
+	     dst - buf < WWID_SIZE - 1 && *src;
+	     src++, dst++) {
+		/*clang-format on */
+		int c;
+
+		if (_is_whitelisted_char(*src)) {
+			*dst = *src;
+			continue;
+		}
+		if (*src == '\\') {
+			c = parse_mangle_seq(src, end);
+			if (c == -1) {
+				condlog(3, "%s: wwid \"%s\" contains invalid mangle sequence \"%s\"",
+					__func__, wwid, src);
+				bad = true;
+				break;
+			}
+			mangled = true;
+			/*
+			 * Set src to the last character of '\xHH'. The src++
+			 * in the loop above will move to the char after it.
+			 */
+			src += 3;
+			*dst = unmangled_char(c);
+		} else {
+			if (keep_invalid) {
+				if (!invalid)
+					condlog(3, "%s: wwid \"%s\" contains illegal character '%02x'",
+						__func__, wwid, (unsigned char)*src);
+				invalid = true;
+			}
+			*dst = '_';
+		}
+	}
+	/*
+	 * Special case: the WWID contains both invalid chars and \xHH
+	 * sequences.  This causes an error in libdm; maps with such WWIDs
+	 * can't be created.  Repeat, and this time replace the invalid
+	 * characters with '_'. This is similar to what scsi_id does.  We don't
+	 * do this the first time around because if we see no \xHH sequences,
+	 * just leaving invalid characters in place is the best strategy (libdm
+	 * will mangle them).
+	 */
+	if (!bad && invalid && mangled) {
+		keep_invalid = invalid = mangled = false;
+		goto repeat;
+	}
+
+	*dst = '\0';
+	/*
+	 * 1. If we found an invalid character, it can't be mangled by udev,
+	 *    use original WWID.
+	 * 2. If we didn't found a `\xHH`, it isn't mangled, use original.
+	 * 3. If the unmangled WWID is known, use it.
+	 * 4. If the original WWID is known, use it.
+	 * 5. If in doubt, use the unmangled WWID.
+	 */
+	if (bad || invalid || !mangled ||
+	    (check_wwids_file(buf, 0) && !check_wwids_file(wwid, 0))) {
+		rc = strlcpy(new_wwid, wwid, WWID_SIZE);
+		condlog(4, "%s: kept WWID \"%s\"", __func__, new_wwid);
+	} else {
+		rc = strlcpy(new_wwid, buf, WWID_SIZE);
+		condlog(3, "%s: unmangled WWID \"%s\" -> \"%s\"", __func__,
+			wwid, new_wwid);
+	}
+	return rc;
+}
+
 int
 alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
 			  const char *wwid, int flag, struct path **pp_ptr)
@@ -65,8 +193,7 @@ alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
 	if (!pp)
 		return PATHINFO_FAILED;
 
-	if (wwid)
-		strlcpy(pp->wwid, wwid, sizeof(pp->wwid));
+	maybe_unmangle_wwid(pp->wwid, wwid);
 
 	if (safe_sprintf(pp->dev, "%s", devname)) {
 		condlog(0, "pp->dev too small");
@@ -2163,8 +2290,8 @@ get_udev_uid(struct path * pp, const char *uid_attribute, struct udev_device *ud
 	value = udev_device_get_property_value(udev, uid_attribute);
 	if ((!value || strlen(value) == 0) && pp->can_use_env_uid)
 		value = getenv(uid_attribute);
-	if (value && strlen(value)) {
-		len = strlcpy(pp->wwid, value, WWID_SIZE);
+	if (value && *value) {
+		len = maybe_unmangle_wwid(pp->wwid, value);
 		if (len >= WWID_SIZE) {
 			len = fix_broken_nvme_wwid(pp, value, WWID_SIZE);
 			if (len > 0)
diff --git a/libmultipath/discovery.h b/libmultipath/discovery.h
index 2ef1d94..4e9c5ae 100644
--- a/libmultipath/discovery.h
+++ b/libmultipath/discovery.h
@@ -30,6 +30,7 @@
 
 struct config;
 
+size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid);
 int path_discovery (vector pathvec, int flag);
 int path_get_tpgs(struct path *pp); /* This function never returns TPGS_UNDEF */
 int do_tur (char *);
-- 
2.56.1


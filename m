Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636999;
	b=Rg51X2nEyoN2WGYR10EkTEEovZRtGCcub+CEdF89nmsqJNfB4Y+L5gPistUgZ1juMFY1
	 B8sZeh8sVoEH+pLFDjN7nGKd5xKkUzifh6rLOUucn51ynWL29zkDKx98Tpa6rvBEdujlk
	 TyoXqRiWHGdiXQGAAKI7E9Hy+bxyeqjM0JZ5RfBBCO+j92mxa0DeH8RTGOs3yOl4ZtOlS
	 CS3v1QtybpWQ+bp60s+1ikxtP3V9bfVzgTQURNNSyenLBuyb6Ebe152nfoIWw51nnHtyN
	 4T+Dz3/JjT1d43FF/ZxJEKe3yyl1A+MuB0jsUpFvaAfjjVvNN26mX+sOM/uTbxFpdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jypkFVI1p8m+eT/3X8wjEX9BLzhTDHYcvcabNREkkjA=;
	b=jq7TSw6y0sx2qq0KW2RdN+H3sX/t3IPsae2WaxfdzOz2bxo7CBOWYDZihXoFmf9jW60D
	 gtO68tCeqMFx3rP7zkDPOGH/W9M0pVFxcYlFfDml8rXXAmo1Y6/ZSlGT6+n/lCmCNBPvc
	 EMmYKT0/fjSOjFAIL4QrADuU0lIm8siNzjYLk3tL+BIaMf/F3LpKUS6YEfUIUwZfczgy/
	 EspdJso/6ywJPQzn0XXtnw7p0Iot9O0RhZLis7kTTQ3yUYJ6uRnh3Htf6n9/qCctA3MPU
	 2EKHOYJVtPDQ1le7DQWbqfkC2/mX7LSPvkP31bw+wq6JSmzCweY+iJMnGloaetwUrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SOI7D2FH;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3644606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3644606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SOI7D2FH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed488691d9so855178f8f.1
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797636997; x=1798241797; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jypkFVI1p8m+eT/3X8wjEX9BLzhTDHYcvcabNREkkjA=;
        b=SOI7D2FHK8L7+2924MkC5vsErZ9meIObr+NyiM8AS0v1QAep0m/ScOisatrth16N6U
         duIjhZEvm0w5o2hMerAQZeJT+ntxBv7Su5FL4sJ5mbAuu9IXBHpSmyfSyNXD2BbMTlcn
         LfvX3vS0ewfYs5OQWawXa1mk//T1STqprx7wewW8KMtuvjLsWs0hfitvgeW+YyRiViun
         HVFDpuufkteSXAPiYph4HU/y+t5JMzpgugg8SOWB+KODUxotFcvYpq4M7O5QgUeEG4IV
         mZ5xCdys6o+nuIYdhe/pKs4R0Cs4LTdhgsN+aarnx7ispVDcxx/X6mrMTQ6xNSinDyov
         tz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636997; x=1798241797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jypkFVI1p8m+eT/3X8wjEX9BLzhTDHYcvcabNREkkjA=;
        b=Zot/+v0ziwfLyOJcy7uBTN0NaiPl5fKk5JvuK3wrE+mLrV2esJiP2sQsniMwPlwARd
         rRFr/Sfvlw6YKPud+GqgWFFjNBWmVAm1eWfv0V5RjjMjIJPA7EoQJ9wAFUwixtiwwF2j
         mpLyjzjJBsLeom4KGNUGHqfT7FEK5xYrQoI8GOpJa3zHsKmBQn90uRqZZlZcvO9PRgTQ
         ns6DTHPh3Vwee4YcU5VyLw2Oy9VCTTFdjDoAAlX84YHqqn0pphpeWaC4A+3Ms6poTedj
         PQtVEV6IkX6ySKHIdr4umCbV/3DJKki61WLUn1FR7zf2Y9Xk0r6P59SK0raK5Qie6gUc
         ijXQ==
X-Forwarded-Encrypted: i=1; AL+hErF0UUFRAmUx7Yqc2Qom0+F1EKOZis+YMls+DQNrknaRfYicR1uXD1lpTAr2XFRs6e5cUvaaLoXi+g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjJeGlTytITxDyjRQogGs3aNuW6X7BBXzVfhP9tkgbdPP82fk2
	DWOM25hHBL80mmNCy7lb1pG2K5zHOCjG59vodmJ1fVTOie5cuYuS/69IWdin9iB8xOM=
X-Gm-Gg: AZFdTZf8Ctl1IWXgqnXFF/+pm/M1KGwaW5PtrlNg+ruHwL6Ea9/DfdgJzycijqgu2sG
	XllzFFKkqXMuvWFldqYKbruRLhWKvgP3Bwx/0E3EwbGpIjV0ykUQJKNe/NFq+3TrGB6hBUaeK01
	/Skf9e+1z1X0LZUHIx6pJy/PEP2Q45GW//5waLK2XOZCokc8Bl99ETgVNBT6R1YsIiqbNjOVDvn
	mXqyplJvCWbME3L85zGEAkfmHRyhZd7XnbKmo0QPKZZE7LSxONFsGbfN2Bjj2rPf76O6A0gKu/i
	SKIaeHrWIFdhKFj1rCkv8VCesjac8f7o4zB8wh9aGkYPprbIgkAmMcXlBx3S+mERiVGPsj3FNu4
	9HQs9kOZg0UGSQMUYAIZlHWZbHHnposwJk0VwmGjQrnDT4RKdLkt8O58Z6OmOT24pjSlN4/opbf
	V3KYCpJonB+UyuyFrx+aOj2/9RiZQAD0Xl1c7Jbr1jk5zD7kndYXYHpbrA+t/DMqeyS3oPMkpW2
	BltUpaL6ndTv3onHF21PpPpEw9AxPCaJ+mN74sZN+/YlvNMdVAgif+SMoDKKqwb6Hs4XW/nYnmY
	I07wLYaSlt9+7rhZ0w3JUCd2jEU91URE/3/55u6Ds/c681wUUvW2K4+MuK19WTb2GhblwX1GW7V
	lj+oROmvXtUgviuk+BwrIdTlhZEirGinA9FdlLA==
X-Received: by 2002:a5d:5f48:0:b0:4ec:afe8:b04 with SMTP id ffacd0b85a97d-4ecafe80bcfmr11204517f8f.45.1797636997160;
        Fri, 18 Dec 2026 15:36:37 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5be5c6a1sm22793280f8f.23.2026.12.18.15.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:36 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 2/5] libmultipath: unmangle WWIDs if necessary
Date: Sat, 19 Dec 2026 00:36:19 +0100
Message-ID: <20261218233626.584268-3-mwilck@suse.com>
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

0. While parsing the WWID, replace forbidden characters with '_',
similar to what scsi_id does, and unmangle valid '\xHH' sequences. This
ensures a), even if the WWID contains both forbidden characters and
'\xHH' sequences. Unlike libdevmapper, non-ASCII UTF-8 characters (with
bit 7 set) are not treated as forbidden. Rejecting these characters would
break the name-mangling of scsi_id.

1. If the WWID contains a sequence '\x..' where '\x' is not followed by
a valid 2-digit hex number, use the original WWID (note: this is a
pathological case, the resulting WWID will be rejected by libdevmapper).

2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use the
original. Forbidden characters are left in place in this case;
libdevmapper will mangle them itself.

3. If the unmangled WWID is known in the WWIDs file, use it.

4. If the original WWID is known in the WWIDs file, use it.

5. If in doubt, use the unmangled WWID (after 2. we know that the
original contains a '\xHH' sequence).

IOW, option 5) is applied when a WWID is encountered that contains at
least one `\xHH` sequence and no invalid '\x' sequence, and which doesn't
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
 libmultipath/discovery.c | 113 +++++++++++++++++++++++++++++++++++++--
 libmultipath/discovery.h |   1 +
 2 files changed, 110 insertions(+), 4 deletions(-)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index 344da19..4af5215 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -37,6 +37,7 @@
 #include "print.h"
 #include "strbuf.h"
 #include "pgpolicies.h"
+#include "wwids.h"
 
 #define VPD_BUFLEN 4096
 
@@ -45,6 +46,111 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {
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
+	bool mangled = false, bad = false;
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
+		} else
+			*dst = '_';
+	}
+
+	*dst = '\0';
+	/*
+	 * 1. If an invalid mangle sequence was found, all bets are off,
+	 *    use original.
+	 * 2. If we didn't find a `\xHH`, it isn't mangled, use original.
+	 * 3. If the unmangled WWID is known, use it.
+	 * 4. If the original WWID is known, use it.
+	 * 5. If in doubt, use the unmangled WWID.
+	 */
+	if (bad || !mangled ||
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
@@ -65,8 +171,7 @@ alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
 	if (!pp)
 		return PATHINFO_FAILED;
 
-	if (wwid)
-		strlcpy(pp->wwid, wwid, sizeof(pp->wwid));
+	maybe_unmangle_wwid(pp->wwid, wwid);
 
 	if (safe_sprintf(pp->dev, "%s", devname)) {
 		condlog(0, "pp->dev too small");
@@ -2163,8 +2268,8 @@ get_udev_uid(struct path * pp, const char *uid_attribute, struct udev_device *ud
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


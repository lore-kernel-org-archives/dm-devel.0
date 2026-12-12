Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035511;
	b=e3LdHMQJ6IQVF7AGcY8C3bAy+GxDhgzs1ILdJvWcCTpWxxS3VCSHt7BY7xIK8NqvXA0C
	 sehjNsLY91kO48cUEkM6H6GOT9t6QTDlpOQtykTiWFEwwbX0z0wFLrujBGfbVOk3wQZ3+
	 b5epRxrMqzENXi394f0bkFmeDEkp5r3d5msDKKCWSo8EpS1kWUIe/182fgIIwkZFWp+aV
	 skezvfiERR0q7vu92RaVLRlEst646nzWKuTwqsC9gvvefelq2YmSaeUSPGab4vngYpgA1
	 GmFpSGOFscmXF7VeGISy7XOdKsgilcBoNaEG+5AZXXQIqWPwTkixf6gxEq4vWdABQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035511;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=GRn2XSKTREbZWP3MU8T6DRwlAZKWrZk4JfzWtXF4Ztk=;
	b=CiLfA+frBlHtEjB5qJRTlMf9dfKr1U3EBfogSurJCz5ZoOU6bIoNS8SppXEL7FHXRpkU
	 Yydd1eezoeRZh0ke/fZMkFAl+XQzD792O5ui0WTSF0JkbrriOT7Ik0pqWCPlycTXqKfab
	 JjnjB/OkLbhs9bQclb15fRphuNbZSWa9YdTCPz/aLXf8fzXLkMvJMi7sUtlwe1bdA2x3A
	 wBjUFu0N8gb+gC5tAQ12Dxtyf3cMPBDlhfBEtRol8KQgQdJkdhDmnkgPnm4QdOnxO37/j
	 +zzxbkK/heEp56+Zuo6xe3WkhhdTXdNzNiEUzftjhxO8jfcKleEsKY/JKkKOc1/U+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FDauD+9u;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D4A606A31A
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 00:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FDauD+9u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797035510;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GRn2XSKTREbZWP3MU8T6DRwlAZKWrZk4JfzWtXF4Ztk=;
	b=FDauD+9u9piKVVns8sT9khoHOlXC/6D40hFhFCmuGjAUFvXEGqfMF2lzccxcnSrKFxxxF1
	T07t9owLJ8Nk/z+JGlwN6CBDGEe1X+pTgxOhJbn/CI0fM6ucn1SWZZ5jlX2gSmAwfzdDLg
	wJOKCZ8c9N5cafvUNOkDeNQ2O+9oTYA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-128-ZXrxHLXJNUqSKH9rwXvIQQ-1; Sat,
 12 Dec 2026 00:31:47 +0000
X-MC-Unique: ZXrxHLXJNUqSKH9rwXvIQQ-1
X-Mimecast-MFC-AGG-ID: ZXrxHLXJNUqSKH9rwXvIQQ_1797035506
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B47DB18004BB;
	Sat, 12 Dec 2026 00:31:46 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 74C52180047A;
	Sat, 12 Dec 2026 00:31:46 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BC0VjJ83239606
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:31:45 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BC0Viku3239605;
	Fri, 11 Dec 2026 19:31:44 -0500
Date: Fri, 11 Dec 2026 19:31:44 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
Message-ID: <axyV8L5B16hypPFP@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-3-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210225456.142668-3-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Z7I3u4BEVih5IUKBojKJi5TH_a3baNnYFxM6oORmIQw_1797035506
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 11:54:52PM +0100, Martin Wilck wrote:
> Recent vulnerability reports have modified the output of sg_inq for
> the the WWID in the udev property ID_SERIAL of certain devices [1], for
> cases in which the device-provided WWID contains characters that are not
> allowed in device nodes, such as comma or semicolon.
> 
> This causes 2 problems for multipath-tools:
> 
> 1) The WWID is now different than before, and doesn't match existing
> entries in /etc/multipath/wwids and /etc/multipath/bindings. This can
> cause multipath maps not to be assembled at all, in particular if
> "find_multipaths strict" is set multipath.conf, or alias mismatches.
> 
> 2) In certain situations, multipath or multipathd determine the WWID from
> the map (DM_UUID) and not from the path. This happens e.g. when an "add"
> uevent is recevied for a map that has no known paths, or when "multipath
> -U" is run from udev rules. libdevmapper automatically "mangles" device
> UUIDs when it creates maps in order to avoid issues with illegal characters
> in device nodes or udev symlinks. When it reads the WWIDs back, it
> "unmangles" these strings by default, meaning that a WWID that actually
> contains a mangled sequence such as `\x2c` will be returned with this
> sequence replaced by a comma [2]. This can cause mismatches between map and
> path WWID, with the effect that multipath or multipathd fail and remove the
> paths from the map. This happens for every path, making the map unusable.
> 
> Problem 2) could be fixed by explicitly requesting the unmangled
> device-mapper UUID from device-mapper when gathering information about a
> map. But this leaves problem 1). Asking libdevmapper not to mangle names
> during device creation is another possibility, but it causes issues with
> udev symlink names etc. elsewhere, which we should strictly avoid.
> 
> Instead, solve the issue by unmangling WWIDs in libmultipath. This comes
> with another problem: in libmultipath, we don't know for sure whether or
> not given WWID had been mangled by by udev or similar tools like scsi_id or
> sg_inq. We just query the ID_SERIAL udev property, which is set by udev
> rules from device properties, some of which (like T10 vendor ID and SCSI
> name string) are mangled by udev, and some not (like NAA designators). Both
> `uid_attribute` and the udev rules can be customized by users, aggravating
> the problem. Unmangling a WWID that hadn't been mangled in the first place
> causes other issues, and while highly unusual, it is not forbidden that
> e.g. the physical model ID contain `\xHH` character sequences.
> 
> This patch therefore adopts a multi-stage approach, using heuristics to
> figure out how to handle a given WWID. The following principles are important:
> 
> a) libdevmapper refuses WWIDs that contain both disallowed characters
> (basically everthing except alphanumeric and a few special characters) and
> "mangled" hex-sequences of the form '\xHH', which it would apply itself to
> mangle such disallowed characters. This kind of "mixed" WWID needs to be
> avoided.
> 
> b) libdevmapper mangles WWIDs by translating disallowed characters to
> '\xHH' sequences when communicating with the kernel, and unmangles these
> names again when it provides the data back to callers. This "round-trip"
> must leave the WWID unchanged. If the WWID used by multipathd contains a
> '\xHH' sequence, the "round-trip" will replace it by the unmangled
> sequence, violating invariance and causing problem 2) above. Therefore
> WWIDs containing '\xHH' must be avoided.
> 
> c) A change of mangling algorithm in udev (e.g. update of sg_inq to a
> version including commit 2fe1452) can cause a different WWID to be
> obtained from udev. That may cause problem 1) above. With a) and b)
> ensured, multipathd should try to find a matching WWID.
> 
> d) SCSI name strings can be any valid UTF-8 string. In particular they can
> include '\xHH' sequences natively, which can confuse the algorithm. This
> should be handled as gracefully as possible.
> 
> This leads to the following algorithm:
> 
> 1. If the WWID contains a forbidden character, it can't be mangled by sg_inq,
> use the original WWID. Unlike libdevmapper, non-ASCII UTF-8
> characters (with bit 7 set) are not treated as forbidden. Rejecting these
> characters would break the name-mangling of scsi_id.
> 
> 1a. (special case of 1.) if the WWID contains a sequence '\x..' where '\x'
> is not followed by a valid 2-digit hex number, use the original (note: this
> is a pathological case, the resulting WWID will be rejected by libdevmapper).
> 
> 1b. (special case of 1.) if it contains forbidden characters _and_ valid
> '\xHH' sequences, it will be rejected by libdm. In this case, replace the
> forbidden characters with '_', and use the unmangled WWID.
> 
> 2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use original.
> 
> 3. If the unmangled WWID is known in the WWIDs file, use it.
> 
> 4. If the original WWID is known in the WWIDs file, use it.
> 
> 5. If in doubt, use the unmangled WWID (after 3. we know that it contains a
> '\xHH' sequence).
> 
> IOW, option 5) is applied when a WWID is encountered that contains no
> forbidden characters and at least one `\xHH` sequence, and which doesn't
> appear in the WWIDs file in either unmangled or not-unmangled form. This
> can still be wrong in unusual circumstances, but as the WWID appears
> to be new, it shouldn't cause disruption as in case 2) above.
> 
> The unmangled WWID can contain characters which are not in udev's
> whitelist. This patch again "mangles" only unprintable characters to `_`,
> in order to avoid issues with symlink names. Whether or not that's correct
> is debatable, but as it occurs before map creation, it's unlikely to cause
> problems. In accordance with systemd code, multi-byte unicode (UTF-8)
> characters are not mangled.
> 
> [1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance for SCSI
> name string and ATA fields (github: PR #83); Apply udev-conforming
> character encoding to VPD 0x83 designator type 8 (SCSI name string) and the
> T10 vendor ID ATA subfield, matching the encoding already used by
> designator types 0 and 1 since commit 4d770f1")
> 
> [2] See e.g. the documentation for the --manglename option in dmsetup(8).
> 
> Signed-off-by: Martin Wilck <mwilck@suse.com>
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> ---
>  libmultipath/discovery.c | 135 +++++++++++++++++++++++++++++++++++++--
>  libmultipath/discovery.h |   1 +
>  2 files changed, 132 insertions(+), 4 deletions(-)
> 
> diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> index 344da19..d09db25 100644
> --- a/libmultipath/discovery.c
> +++ b/libmultipath/discovery.c
> @@ -37,6 +37,7 @@
>  #include "print.h"
>  #include "strbuf.h"
>  #include "pgpolicies.h"
> +#include "wwids.h"
>  
>  #define VPD_BUFLEN 4096
>  
> @@ -45,6 +46,133 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {
>  	[VPD_VP_HP3PAR]	= { 0xc0, "hp3par" },
>  };
>  
> +/* from libdm/libdm-common.c; license: LGPL-2.1-only */
> +static bool _is_whitelisted_char(char c)
> +{
> +	/*
> +	 * Actually, DM supports any character in a device name.
> +	 * This whitelist is just for proper integration with udev.
> +	 */
> +	if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') ||
> +	    (c >= 'a' && c <= 'z') || strchr("#+-.:=@_", c) != NULL || (c & 0x80))
> +		return true;
> +
> +	return false;
> +}
> +
> +/*
> + * If s points to a valid mangle sequence "\xHH", return the value of HH,
> + * otherwise -1. end points to the terminating NUL of the string.
> + * udev mangling always outputs 2-digit hex numbers.
> + */
> +static int parse_mangle_seq(const char *s, const char *end)
> +{
> +	char hex[3];
> +
> +	if (s + 4 > end || s[0] != '\\' || s[1] != 'x' ||
> +	    sscanf(s + 2, "%2[A-Fa-f0-9]", hex) != 1 || strlen(hex) != 2)
> +		return -1;
> +	return strtol(hex, NULL, 16);
> +}
> +
> +/* Allow non-ascii unicode, but avoid non-printable characters */
> +static char unmangled_char(int c)
> +{
> +	return (c & 0x80) || isprint(c) ? c : '_';
> +}
> +
> +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
> +{
> +	char buf[WWID_SIZE], *dst;
> +	const char *src, *end;
> +	bool mangled = false, invalid = false, bad = false;
> +	bool keep_invalid = true;
> +	size_t rc;
> +
> +	if (!wwid) {
> +		*new_wwid = '\0';
> +		return 0;
> +	}
> +
> +	/* the length of the string might be > WWID_SIZE - 1 */
> +	end = wwid + strlen(wwid);
> +	/*
> +	 * A correctly mangled string doesn't contain invalid characters.
> +	 * In particular, if the original string contained `\xXY`, it will
> +	 * itself be mangled to '\x5cxXY`.
> +	 */
> +	/* clang-format off */
> +repeat:
> +	for (src = wwid, dst = buf;
> +	     dst - buf < WWID_SIZE - 1 && *src;
> +	     src++, dst++) {
> +		/*clang-format on */
> +		int c;
> +
> +		if (_is_whitelisted_char(*src)) {
> +			*dst = *src;
> +			continue;
> +		}
> +		if (*src == '\\') {
> +			c = parse_mangle_seq(src, end);
> +			if (c == -1) {
> +				condlog(3, "%s: wwid \"%s\" contains invalid mangle sequence \"%s\"",
> +					__func__, wwid, src);
> +				bad = true;
> +				break;
> +			}
> +			mangled = true;
> +			/*
> +			 * Set src to the last character of '\xHH'. The src++
> +			 * in the loop above will move to the char after it.
> +			 */
> +			src += 3;
> +			*dst = unmangled_char(c);
> +		} else {
> +			if (keep_invalid) {
> +				if (!invalid)
> +					condlog(3, "%s: wwid \"%s\" contains illegal character '%02x'",
> +						__func__, wwid, (unsigned char)*src);
> +				invalid = true;
> +			}
> +			*dst = '_';

If keep_invalid is set, we shouldn't set *dst to '_', we should set it
to *src, right?

-Ben

> +		}
> +	}
> +	/*
> +	 * Special case: the WWID contains both invalid chars and \xHH
> +	 * sequences.  This causes an error in libdm; maps with such WWIDs
> +	 * can't be created.  Repeat, and this time replace the invalid
> +	 * characters with '_'. This is similar to what scsi_id does.  We don't
> +	 * do this the first time around because if we see no \xHH sequences,
> +	 * just leaving invalid characters in place is the best strategy (libdm
> +	 * will mangle them).
> +	 */
> +	if (!bad && invalid && mangled) {
> +		keep_invalid = invalid = mangled = false;
> +		goto repeat;
> +	}
> +
> +	*dst = '\0';
> +	/*
> +	 * 1. If we found an invalid character, it can't be mangled by udev,
> +	 *    use original WWID.
> +	 * 2. If we didn't found a `\xHH`, it isn't mangled, use original.
> +	 * 3. If the unmangled WWID is known, use it.
> +	 * 4. If the original WWID is known, use it.
> +	 * 5. If in doubt, use the unmangled WWID.
> +	 */
> +	if (bad || invalid || !mangled ||
> +	    (check_wwids_file(buf, 0) && !check_wwids_file(wwid, 0))) {
> +		rc = strlcpy(new_wwid, wwid, WWID_SIZE);
> +		condlog(4, "%s: kept WWID \"%s\"", __func__, new_wwid);
> +	} else {
> +		rc = strlcpy(new_wwid, buf, WWID_SIZE);
> +		condlog(3, "%s: unmangled WWID \"%s\" -> \"%s\"", __func__,
> +			wwid, new_wwid);
> +	}
> +	return rc;
> +}
> +
>  int
>  alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
>  			  const char *wwid, int flag, struct path **pp_ptr)
> @@ -65,8 +193,7 @@ alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
>  	if (!pp)
>  		return PATHINFO_FAILED;
>  
> -	if (wwid)
> -		strlcpy(pp->wwid, wwid, sizeof(pp->wwid));
> +	maybe_unmangle_wwid(pp->wwid, wwid);
>  
>  	if (safe_sprintf(pp->dev, "%s", devname)) {
>  		condlog(0, "pp->dev too small");
> @@ -2163,8 +2290,8 @@ get_udev_uid(struct path * pp, const char *uid_attribute, struct udev_device *ud
>  	value = udev_device_get_property_value(udev, uid_attribute);
>  	if ((!value || strlen(value) == 0) && pp->can_use_env_uid)
>  		value = getenv(uid_attribute);
> -	if (value && strlen(value)) {
> -		len = strlcpy(pp->wwid, value, WWID_SIZE);
> +	if (value && *value) {
> +		len = maybe_unmangle_wwid(pp->wwid, value);
>  		if (len >= WWID_SIZE) {
>  			len = fix_broken_nvme_wwid(pp, value, WWID_SIZE);
>  			if (len > 0)
> diff --git a/libmultipath/discovery.h b/libmultipath/discovery.h
> index 2ef1d94..4e9c5ae 100644
> --- a/libmultipath/discovery.h
> +++ b/libmultipath/discovery.h
> @@ -30,6 +30,7 @@
>  
>  struct config;
>  
> +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid);
>  int path_discovery (vector pathvec, int flag);
>  int path_get_tpgs(struct path *pp); /* This function never returns TPGS_UNDEF */
>  int do_tur (char *);
> -- 
> 2.56.1
> 


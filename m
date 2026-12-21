Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821737;
	b=AoVCD9SQxZefZhpIKBwHy+rIPsU/jRSuvI64Y0LBiuK2cn/J5+Fy4zn/DjtXsegvaSUy
	 1TH0Vm698A63zZ1PQzLSLQce7g+LVpBsVeuEykkhL2xcj374aLdUcoC2+W+dx7wSQW0vz
	 o7DcS8VukmL9OuCy+rgz5c3dHykPlLx3qg4kQlSk0ZSwgQkowN7MzTtK0ipQjqUCNFShc
	 GAzs9RDd+LGDcNO2EyPxKlcGVo8CBE3bqv7yPavn663ILx9K1eWd/HG0oZm7xhzCkUdpg
	 LoepZnqqXWRwrZ/zBnR3PDctEyGWBpJOOodTThTSv0HmRVIXgi44HlIDSG4K7d3kT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821737;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=xayiXsIUGM5X+WkooqbCI7LoDwuvKY7gMFQ1Raqq0rI=;
	b=T3aUlIJxrvDOUewu7p7SckMd2KIBNPQ6N9NPRfZSlxZYISxoKRVNY374Sc+HzDYD9faq
	 /dqJW9gr0RPMcuKej6QX660wx1sSU8YGCDs89UvXPMBOYIWb8fz9KRJ619MGz6PbDs2YY
	 IGreztDOYR3eoIU5VSQmW5rCCRWy48R4+PHj/9YQz6+8FIihtLQDhwskuChJbcmqEWNPg
	 TMSQZGUZE9sv5DLPQi7OyPk00+MzoQTkMF3FbBnLoglPcY9dqzzInI7cE72aIjkQBg9Rt
	 xy2b8lM0VJhZ79QmjxqF91KBSAATW/OGuRGF0CtVLPfr36zihz8bgGuj772QWjVVLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BOpBJPv9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB445606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 02:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BOpBJPv9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797821735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xayiXsIUGM5X+WkooqbCI7LoDwuvKY7gMFQ1Raqq0rI=;
	b=BOpBJPv9HxEF6FNI6tG6sFq5I1WXVXjueMlDuSDUnom9BOIWE0nHrD8qgEqnZFyJS7WYRx
	DVqfY0JgPMWA7ue0XonTn/Kv7txLaU0Kv00EtvWMTllax0B3lxLVJm88XO1tJBUSBL2Uhq
	I+EuTcoXFozjwpt8WUBBFAV+4HdrlDA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-225-UVoUiu8kM9maI04t0CRsVg-1; Mon,
 21 Dec 2026 02:55:33 +0000
X-MC-Unique: UVoUiu8kM9maI04t0CRsVg-1
X-Mimecast-MFC-AGG-ID: UVoUiu8kM9maI04t0CRsVg_1797821732
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DF04D180047A;
	Mon, 21 Dec 2026 02:55:31 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 771731800488;
	Mon, 21 Dec 2026 02:55:31 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BL2tUJa2963396
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 21:55:30 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BL2tTli2963395;
	Sun, 20 Dec 2026 21:55:29 -0500
Date: Sun, 20 Dec 2026 21:55:29 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        Martin Wilck <mwilck@suse.com>, dm-devel@lists.linux.dev
Subject: Re: [PATCH v5 2/5] libmultipath: unmangle WWIDs if necessary
Message-ID: <ayiVIdxtn9JWLeqt@redhat.com>
References: <20261218233626.584268-1-mwilck@suse.com>
 <20261218233626.584268-3-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261218233626.584268-3-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oMle0oL-VQgfQHYx3jhXXgjmvp0nfJAjb4mu1_R4S7I_1797821732
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 19, 2026 at 12:36:19AM +0100, Martin Wilck wrote:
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
> 0. While parsing the WWID, replace forbidden characters with '_',
> similar to what scsi_id does, and unmangle valid '\xHH' sequences. This
> ensures a), even if the WWID contains both forbidden characters and
> '\xHH' sequences. Unlike libdevmapper, non-ASCII UTF-8 characters (with
> bit 7 set) are not treated as forbidden. Rejecting these characters would
> break the name-mangling of scsi_id.
> 
> 1. If the WWID contains a sequence '\x..' where '\x' is not followed by
> a valid 2-digit hex number, use the original WWID (note: this is a
> pathological case, the resulting WWID will be rejected by libdevmapper).
> 
> 2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use the
> original. Forbidden characters are left in place in this case;
> libdevmapper will mangle them itself.
> 
> 3. If the unmangled WWID is known in the WWIDs file, use it.
> 
> 4. If the original WWID is known in the WWIDs file, use it.
> 
> 5. If in doubt, use the unmangled WWID (after 2. we know that the
> original contains a '\xHH' sequence).
> 
> IOW, option 5) is applied when a WWID is encountered that contains at
> least one `\xHH` sequence and no invalid '\x' sequence, and which doesn't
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

That's way clearer. Thanks

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>


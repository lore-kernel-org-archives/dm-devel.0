Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636993;
	b=2esfteTXcZ34/SgcT1NUCEj9fOF0Ru4r79fC+klYwIQQkhoiZXTOazo7SG+H2nMkH8TU
	 625Lg6oLvIYpylW08SkZAshSMWryZ35aCrah1KVMah52+I+r6c/NfyWNu/SWP5ayUNu3W
	 Y6H+WkZLWgK181UidHb6oJQlJ7h3vp7Frw5OTkUlqQJM/HwJEoZwLmtXgmxpwqp08EgOB
	 IvbW1RpWXhiGYfSbbRiWzoqnjStwDqDj+TpvcjMKZ6I4bZrC5+w1yWuHpxtNfQoZMP4cZ
	 Drl8aPuPncYSS1CAi7IR5jKO+sEmPeTrRE447RjHtdJITrmvg40x9I5zolmNCPR/lig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
	b=EuO8Cy1AxGMSmBoWX5cggo9/GSBhrAHoV6bdQtOUOx5MRnXgkLVg5gRNMcHjQolQcm8U
	 CX5T858uHICYQMP9p8yEQBlXYpRoT2eRbsy9017KDNFj3bFUBJ2W72btxe63N0XmqO1ZN
	 M1oRqq7qxedDogLLnmWJvKO+SJkMRCEQDjODHgs4E0kCLxXRtvkTkm0AXMUA6By+C/4fW
	 lWZoQwbB8H8/3fFQzljjWq2JcfITJiKPQ66brXbjTMX4UXdzLeyfE4V9ZRrw/satFAsug
	 by5bAmGgrREL0N3atMRubjBIG3fTajWmFHL8aYClY8VjqeqE7qVVni+r0WsBJD2DH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SvwJOfU0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88172606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88172606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SvwJOfU0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1717698f8f.0
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797636991; x=1798241791; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
        b=SvwJOfU0drh9tsZB7JjN0fo/SmAlTkpv9/oYXHSakNHszPSN+KiRPXW/Xij422Yon7
         ArfjHHGbqof7OwcdWasq9wt4VECeyYn3y8bIRstn524oZUyHWSB54lBSQdFL1biVabvd
         3B0qzPTmQwVFr9s0fO8Pg0JPoWqfbZOIQxwQ1iyRVN0mlZyoY8PRH6cQlTzsE5eUhNo2
         NO8pQPFTzG3SVHsvKL7180BMwO/XgDvIKt0DLLXgLtVm61+YqYPqQY7tMRL49TS+GjwT
         TibSjjHyZx1TkLzbhirNgpsgTyHSG8q6xbZqclSQ5rY4WnMplZWZXbh8KEWPjiH1MxD6
         5ZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636991; x=1798241791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
        b=a/71Cq4gn7Yi5t+Fpd6jALjnoqHQkgGF/AUZu5P80wtwEmjL7qIq5K/DJR2v57gnjd
         58UEEjYyrOF4Q9NSPsFF+YigFYFcmC/1Ur6F4Abf1+GVXiSE8CN6Pnj4tKJ3zKC5Sl4j
         iLvCUaDg6guo52ZYMVBtZwBJK3L+CWgP+ImIavT3TmRwwjvB9Q0pyRXr97852FboKM3e
         izmlXyoYAWGtndJrY/I9lWw36U+REJJ2kA13i+zMxsp9VHmPNgWpzULC5LGQvPhKLtus
         p9pCxRCi2gTNs0Su/xgCrWAAPfq5TziLUxjyGOgJnxuMaz0CSmz0DjmrVTlPCFx+J10/
         hJWg==
X-Forwarded-Encrypted: i=1; AL+hErHoVzED+ai+TBWKmklmXEI6OC593p7lOmj6ND4WkY8wnMU7RFh2qaGiT36KYxJ77gz8U4h4VdpNMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMOu4osbNVsipxeqZcEb9YMGvndcqJioQx+LpcZFdFyqbzlldl
	IPtvrhjyVNeIxyR35G+n2pQEgpH7pRCKqwzDQqw0m3n+6NUY2ux/6WdwJwstqatQncA=
X-Gm-Gg: AZFdTZe11Y4LaC30Su4ZBGrEjHdyWNQKur9xxq6N9mbT69nQgQpESWdEAV/bX8tFXN9
	gx3HYXLuX0ENctnF39FpVM+rgVLbsJtpD2XHSyrCenSbxUFj5WxGbH7/mjlg9b/+FcBUGokhOPE
	HLb50JHrmTJ/gi77RW66M2QCu1zARR/GfBQCaaR04qQVtgdrNUqYw38d9cFED2ikqJKh0PnQitT
	Wp0vHRcNv0DU6ECVAX9ngpvOxTn5S29Ex8JmlO9dnWGiBlKYEN3ATbW+bTNx3scCeGnP6EWyn6x
	F9M/oYiWvhQSrS9BhNVCJjFhfI6WKFU2idGFDsCw5LfR1cmP1WfXfy1/uUKmaMN4JVeKLJ7Sf+G
	yz+0LlRby2JnJI2sPEFca6ggMWj6AmsqiaCG2YyxuTkdUPPbBhNb+jEN3b3WeOL0Vgs35sK+zCk
	ZjZVxUtrGyuUjV3aAid7A9y/1mkDLAF4tMfRD9y4/sqUgoAY6XK45dEiALF312UMUqclnKHPUuq
	0pihQZZUlEqsoloF+6b3TSQ4J5CfXa6qUO0mMuX1gbAw6L+x/XFvcKNJ8B/ujYUw93G2nL5U94i
	R9qxDZLzT32hH797TYzfKv0/flo/tAmXFnMrgI474IFe651Dq9fctN0HoII1Ty7coYoXClwlwyi
	BsSzHajsCz41ruqyLfoIrF3BrTXMNz8WJbbSGVeE=
X-Received: by 2002:a05:6000:60f:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4ec1f2a1ac9mr13052200f8f.54.1797636990756;
        Fri, 18 Dec 2026 15:36:30 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c41cf49sm21800048f8f.43.2026.12.18.15.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:30 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 0/5] multipath-tools: unmangle WWIDs if necessary
Date: Sat, 19 Dec 2026 00:36:17 +0100
Message-ID: <20261218233626.584268-1-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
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

Recent changes in sg3_utils have changed the way certain WWIDs are presented to
the system. This may lead to maps not being set up or even being destroyed
or removed. Fix this by "unmangling" the WWIDs similar to libdevmapper.

The main part of this series is patch 2/3, it's commit message contains
detailed information. Patch 3 adds tests for the unmangling functionality.
Patch 4 and 5 are new in v4 (see below).

Patch 1 is a small prerequisite.

Comments and questions welcome!
Martin

---
Changes v4 -> v5:

Simplify the logic in 02/05 (Ben Marzinski). Instead of repeating the
loop with the "keep_invalid" flag cleared, simply always select the
unmangled WWID if mangled characters were found. This has been
thoroughly tested to yield equivalent results with the v4 code, while
being significantly simpler.

Changes v3 -> v4:

After the discussions following v3, changed the unmangling algorithm in
multiple ways. In patch 2/5:

1. non-ASCII UTF-8 is now considered "allowed". This fixes most issues
   with scsi_id.
2. strings that contain both an invalid character such as ',' and a '\xHH`
   sequence would cause libdm errors. They are sanitized by going through
   another pass, and substituting the invalid chars with '_'.

The discussion on v3 had revealed that it is not sufficient to just look
at multipathd's unmangling itself. Instead, we must consider how external
tools (in particular, scsi_id, and sg_inq before and after commit 2fe1452)
mangle a given string, and what the end result is after our unmangling.

Most importantly, no matter what the input is, the unmangled WWID that
multipathd eventually uses should not contain any `\xHH` sequences any
more, because that would lead to WWID mismatch when libdm mangles and
unmangles such a WWID string.

Therefore, with the help of an AI agent, I created another set of test
cases that include a simulated mangling step of all 3 tools. That is
patch 4/5. Analysis of the encountered problems led to patch 5/5, which
enforces the above principle to eliminate all '\xHH' sequences from the
WWIDs that multipathd uses internally, no matter whether they originate
from 3rd party tool mangling or were already part of the original device
WWID. This would actually improve the handling of not-mangled
"pathological"WWIDs, too, which would have caused errors in libdm in
earlier multipath-tools versions.

Of course, all this is rather theoretical, as the kind of "pathological"
WWIDs that cause issues with the unmangling algorithm are extremely rare
in practice.

Changes v2 -> v3:

* Patch 02: fix two issues suggested by Ben Marzinski; print warnings
  about characters with bit 7 set only on verbosity level 4
* Patch 03: add one more test showing that the unmangling algorithm
  does not depend on the order of unicode chars and \xHH sequences
  in the WWID. Kept Ben's Reviewed-by: in this patch.

Changes v1 -> v2:

* Patch 02: several fixes suggested by Ben Marzinski
* Patch 04: dropped, it would risk being killed by SIGBUS if multipath
  would truncate the wwids file while multipathd had it *** SUBJECT HERE ***

Martin Wilck (5):
  libmultipath: constify functions in wwid.c
  libmultipath: unmangle WWIDs if necessary
  multipath-tools tests: add test for WWID unmangling
  tests/wwid-unmangle: add mangle/unmangle round trip tests
  libmultipath: maybe_unmangle_wwid(): unmangle repeatedly

 libmultipath/discovery.c | 151 ++++++-
 libmultipath/discovery.h |   1 +
 libmultipath/wwids.c     |  19 +-
 libmultipath/wwids.h     |   6 +-
 tests/Makefile           |   5 +-
 tests/cmocka-compat.h    |   1 +
 tests/wwid-unmangle.c    | 942 +++++++++++++++++++++++++++++++++++++++
 7 files changed, 1105 insertions(+), 20 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

-- 
2.56.1


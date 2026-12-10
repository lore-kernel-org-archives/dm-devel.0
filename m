Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943301;
	b=Y4raW6X9ibRL/Ewy/G9KuVvqTQwdESApU3DRrGVnYxqYptXVVXy0o+j1NnUBXd6q877S
	 iIyNEkHaSsnzvzFLQDVvBvzc0QzcU9oNX+yb0SmD6N0LUo6quu7+IS5eJKbJqLIwKrzbk
	 Ln44n5V5zCHSCLIsqYSee6n2/pdL7qRdGmE0nU1SzDd3axMqdd66ZBwZX2OEFn4iJ8H8R
	 6fHsyBHQLib70qs64VoJDi9EB+xfR+w2+H4Yb165dOUiMJQzNaUBo1qFuLnu7U1G7ioJ9
	 1DZwmUm+gFz26cRiSY2SoxPJNlfqspR1SSEJqSMNPjc1w30eyWAd7p2e9k4A7L7i/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
	b=N9NqQ7a5x+OumjPETtNZoaR/ymN1aTzJVmN1W8qTsao6aAK/egGIFJLPeXGKWJ5d4A1e
	 k3bdpvnbYKJTu0dJ6cXI73B2Fy5Mzxjhun2n5SNWcLjjThExkdQp9Bsg6MtDdP90vpUEh
	 waa5FxwWYxx2OzQpIOTb6aWQ/77xNxcEG4wcGEpUHR6z5ds9MiXPjLJrmt3AKFo2cWz8U
	 h2R/SsHQK0cFpjQIl+Bf/h63J+xksswgb2ZW9wtkiQzFE6XvaYSsppJ0cQvM87Ax51hWk
	 UEjRCSovDqeIye3mneM0xVPUw86OHbET/rYO/+OFxzPEHvE9Ap5wpJKFAB5wGYEDBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PAUaVYJD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5249A606A31A
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5249A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PAUaVYJD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2753465e9.2
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943300; x=1797548100; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
        b=PAUaVYJDahhmCrUV5Weo+4WfwLMxC9m9c61LsYkfZUTIsczS7MBXFkMOWG5+fP6mGU
         PvnEv05O0QXlXIQJQiv8wbUe/YXAaa8+5+iFLLNRqLz4bvAizx4hjYNx9Ds2yED995ah
         bvPdub/014z+xwWTzVNunthjW/cijY+Wm+sC/QNsRuzMtc+MuGZudFknk4bNf0XUhhxP
         SuEhTs0ps60catbUlTCHybQqcqSlG//MAUJJh5DuX1b9uK488owhoOC+ZUUYnOvnLDTG
         M4aw+4gLnsT4sZIgAVnRS4wC3MYmfnnXhNljwjYPFUebPFTJNT7HtRbJIEKpVU2taHEE
         wdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943300; x=1797548100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
        b=bXME/Xt8bAoKIpyd6Lr/cs1kg2Trdr1qgw0nVn8ORwnm1Om9AwGH7CTG3LVBXqWAV8
         UubCelN71TLZIcTfqMiL5AWdM1R+nIfhYKMcsgYy3LzG9jJWMfhC69HGgpJfptJV43IA
         M7fp5LtF1tT4DBZAxzw9QQTg5VkgFqNglKiKJyGaOVSnAgImYU2ENgBnE4fzN81e2zGO
         /WCcjqvpB5T3DoqPRHFKQnD2uSzqAlYEtN8klRqzcsnwJ51Apj1LDR5PCLt3OFFq3Iz1
         BzFiOtyWe9GWTMSvI7ObvhWyn7SLm4Cgg74w1l1Z+h6US4D/fRDQt8tERkz9IU27Dsxf
         ns4g==
X-Gm-Message-State: APuU4Z8ShB8Uf2JTbSUrSSSJnHtu9n/bY0PTsHs3+ZccrbfAlhXPvsAx
	jeu+Y4/L96Ym4E1yLR6NkVCztKAm/kOp/veVVRCSN7TIfdhHGezIpeCNCUGbN/we1avX9WfSFAv
	ERLvbyE0=
X-Gm-Gg: AZFdTZdT+BO/LazOcmHRomtbuPmn8IdkFi3OcR/DV4Y22MqXxyKPAdiO9T+hHUvsqpF
	lW1SftKiqClI58TEWCe1rInqH/DlD7brmxkKlZPkkRq4pwkRTbV5JK6aFbIG/QCArXNYswiFvZV
	moKPIBVaoGgDaGiCaxIAQhumVBpn8nannhczm6GlpbXEnYbA5wWSWFDXNfvJV2TX3UJ4mZgAPBW
	qjSSmAJVZIUBkmRuKrWQENvzpSq9LGYUzLeXkZhwQ7630K2fIoDRcF7NGyKZv3s09YaL3tBb3J2
	DT6cfVF2Id19LQuJ4jD62yJGfQok15oUz0iYnVvLPbJ7cLa+tis6+OXj+T2i3nWwZ22Lvqznq8n
	90kEm1SMmvkdDXDi9MOsXa6xVMMPK2AygzXgkkNi6hRcY8O3YhzidMNubLXiZmbDqa9iIUCDmcp
	CjaUpNVXoODAK7t9BJnGHVAA5n7YMjlCLz3+WU5g+CqMAQ7F2boxBNzG6S+bdp9tz8zj2U6OKtn
	aofo3XX77wS01JCEySwNtTmk2wyu8xQn+8xp1E1+3dJRLJAFhCeOhGJuCF9NjjfO/5tlqBdpEE8
	uN5/daeUy1/c/mt6xHPnkgD+B4gSTH2x/1VDKHpFbBqYGjJhJnw5ESFdVxVnwxM71kl8U6aqctX
	HDY7lxSBS2YC7AmbUgdJOe+R8So6rm8EzS5R17Q==
X-Received: by 2002:a05:600c:8b64:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc27a332b9mr13195855e9.22.1796943299685;
        Thu, 10 Dec 2026 14:54:59 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm2635165e9.15.2026.12.10.14.54.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:54:59 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 0/5] multipath-tools: unmangle WWIDs if necessary
Date: Thu, 10 Dec 2026 23:54:50 +0100
Message-ID: <20261210225456.142668-1-mwilck@suse.com>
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

*** BLURB HERE ***

Martin Wilck (5):
  libmultipath: constify functions in wwid.c
  libmultipath: unmangle WWIDs if necessary
  multipath-tools tests: add test for WWID unmangling
  tests/wwid-unmangle: add mangle/unmangle round trip tests
  libmultipath: maybe_unmangle_wwid(): unmangle repeatedly

 libmultipath/discovery.c | 173 ++++++-
 libmultipath/discovery.h |   1 +
 libmultipath/wwids.c     |  19 +-
 libmultipath/wwids.h     |   6 +-
 tests/Makefile           |   5 +-
 tests/cmocka-compat.h    |   1 +
 tests/wwid-unmangle.c    | 942 +++++++++++++++++++++++++++++++++++++++
 7 files changed, 1127 insertions(+), 20 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291919;
	b=jHAhQ6TyVuzwtu8z/OHIYR4WaBiK11n4aavcnCgntWeWxJc3G85cj5L3CgigSDgsfCdh
	 cU68KXHdjD0psn0i7Lhnnc16x7RYx+3Ee1OC0QmT2w30DyxwsUvFfJojfFVZ9fEL+hcQn
	 mRZy8uMJQmdnFa3cUYqtfP0/D5Q9Zuw/0F99CznJRAQU2W++NU2aUO9LYr6EV6d4aqUTq
	 ewPNBSrQZfTLLE/tepT2cY4hQvMHjVXtDpHbzcDbzERKi3BB68jbZBXiGZlW3lMGGiZH8
	 8NxC66gFjehWt/ofdBoQWGgfEKXp2NGFPRhKqFjdzdMnRQoTmzmULd22yzraFnek5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vVLkmupTRN+t12dpEHQZ4QXk4d8+y6b/X21KFqElVAA=;
	b=KcKcQOyE1z+om7yWcLTNqK1Qr4i1Ul5VpefIkfdmlX9vf4ORTT46ODHWGUUsph16XUAK
	 foMjePzNrMUlEgYXuj5ivtrqK8QnWVFY/IZpdTqhPDAzTWKY89bc4dFdXkDm6ljei775N
	 haSJpP20UWsdoJD4FeLW1BPWFwFJV1+b4nqA7c1naEfB7FZFdMpwtKJwJNi9GYxvcMH4f
	 sSITRKRXcUUY0sNvcZzDwmVTDRrTDKv8YuGl53LG8JitcDnZJ97Tv4vKSLOVPZRZ3gR/X
	 +P4lJUkRe+hzBVq1QD9qprnF9a2iJSFvEE0kys69qCE7mMsyjyT0VsuwecMUkZSyOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Bh9IxmfE;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01474606A321
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 23:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01474606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Bh9IxmfE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so277030eec.1
        for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 15:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797291918; x=1797896718; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVLkmupTRN+t12dpEHQZ4QXk4d8+y6b/X21KFqElVAA=;
        b=Bh9IxmfEPEJXPSihLhAF7OKsiltiTxMPCOsyEVAmuev6duZtgzmgjiufi5rWfBAGzD
         1LiJQk7YP222Wl9s/kzjuLK2/0iAoqcQWAjDFDdkWABI4+eA4kgsb0aN5je2CxYVH3dK
         A/qxH+5oYxC+5dG5LizaUq7nTHruOr/jpMcAy69zrg73DzKjQ5jg2h9zilr4NiEGHVoF
         EHsakL7fW2k04SHGGEDyV8q27W1lO4zqmS1mGuK/4dzLPnODJt7sI0IO6zlfV4oS51cS
         68fWXgbF83un9ZLJc3NbL8AKIZrwjrCj1dHscXqStNb4EL1i0BA2x1qwytPWWPxqidvB
         6zpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291918; x=1797896718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVLkmupTRN+t12dpEHQZ4QXk4d8+y6b/X21KFqElVAA=;
        b=V71DCZ5OT359G/2canNDO+d6aTKcdPOPZJ67eRgKgjX0QCvMM69nMqAGOgVbaLorAs
         KF01Oca8sQC3AoxTet8ZTrf5n7VHenQHqmmyEC6CLepVxPswYwODS2CqF2d60pj1hr65
         h+IE8lg/o059XBgb13rmekW0DoaV67zz1A8CX0kdARABop9clG+ilGlP8q67+jnXXxsW
         YpTEXIhDlZuvccZ1sFoYDvjvmbYot9QlrmUed/p25ehugFSBZ9E7rBIwudL5uueYzyad
         IMCYE9qE99IlvGEwo8eMWxG8/7Qcy1kV6D7PWdhsmFJXsaWxOXK/nMRqd/7eHWB2pDXk
         Y7Gg==
X-Gm-Message-State: AB4q+uGJv2N8toxZYrR4XhxfvuBbw18RmK8DcASqwExk2eeOumDunPbO
	W+KODIb2cJf5oyZY+qz97MjmGB8ndJXdrFwz17MWT5vUqq1ONTDdqVT+XFl44Ct6TuEAyuCh20/
	JSo2/0Elfq8zRM5Ra7IUHkCfgRb/FaCpT8BYAfmL8VFr93MzmKAzKBZvK+hDOEi7ibhRwA5HVPX
	Z/ft5Qq6auIUIExehDCoBWr3l4PrUexTsMcNjSaB2yJITaR5A=
X-Gm-Gg: AZFdTZdhWatUSUDLoyiFciRK2ObdDtyRq3dWMev4/c2FFz5sDVlZ/7ldghHD1qU7VJi
	EAlhyjoRwRpBuTBsZKRCX8KVxCficdpOgpPhgyG2obwRtGkSwxtCOPWdRi6FZxLW1Ze+syUFyC+
	OWxpPj0BLgte9yh1fPlHNx25Nyl1oCB7ixT6zmGESvrvYJx/EG5eV3pJchqUaOrq9LgtwnJdek8
	8jMJBTYhgbTDn7/wG/56B/fXmd3tK1ylcbOzJbaUAftY41twoxSSTY4R8go8kL0NRFOJvlhk9Db
	nxL3Ze2ZYx7/UzHNI32FqfLpNzegjlXSyUna9PQaE16CiB8/atF/M5ULzYGmcAFo/hd3JhEpYVE
	AXFxSUMU3feeZhaPot/8yxicquz+jaLg8MJH6R6clox2yF6i3l8mwn1rp6BPyvPbxEKp6NauMjj
	fKm2bJKLG7WHXg1pvErdOkcQ1/m8XRWSKWUyoqrOYDQAlXi3tYwEzCylWpSmlF1c2zqqJKJ8OcI
	1USfkwZnkaoOddGYPOQ2IvIucE3KGW09ktuSupLcsE19beGum7VTylhHPSHVpQVzepoqtZWgFRx
	fXoSdFmw8x/ttDM8gQ3+HpKruPZV4pAOtM/tHtt6BP+RqzBaGnYMoGq042g9ARg0KQU0Izdm78M
	2rDRjCE2KuVSYblf3RLmaA+ihxhVuDyc941VMaS/ikMX4N70JPobDztqliZ+opC813FzdK2bvRO
	dRZEWhkrWgoBV7V9HfH60PHvdE
X-Received: by 2002:a05:7300:2389:b0:387:491d:728d with SMTP id 5a478bee46e88-38a407cb648mr407507eec.1.1797291917751;
        Mon, 14 Dec 2026 15:45:17 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.201.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm290911eec.14.2026.12.14.15.45.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 15:45:17 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: dm-devel@lists.linux.dev
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: [PATCH v7 0/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Mon, 14 Dec 2026 15:45:05 -0800
Message-ID: <20261214234506.72037-1-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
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

During an array controller failover on an iSCSI host, multipathd
briefly put a path to one LUN into the map of another LUN, and I/O
meant for the first LUN landed on the second. See the v1 cover letter
for the full sequence.

In short: a change uevent reported the wrong WWID for one path. The
removal of the path from its map then blocked for 4.4 seconds while
the map was suspended, and the re-add used that same, by then 4.4
second old, uevent to put the path into the wrong map. The next
INQUIRY on the path, 140 ms after the re-add, returned the correct
WWID.

Changes in v7, after Martin's and Ben's review of v6:

- v6 left a PATH_PENDING path in the path vector with its udev WWID
  set and added it when it came up. Another uevent could have made
  adopt_paths() put it into a map before the WWID was checked. A
  pending path now takes the same branch as one whose WWID the device
  doesn't confirm: the path is left out, its WWID is cleared, it is
  marked INIT_MISSING_UDEV, and the checker retriggers udev after
  retrigger_delay. add_when_online is no longer used. Doing the SG_IO
  check on a pending path isn't an option, since the INQUIRY can block
  for 30 seconds with the vecs lock held.

- The over-long line in multipath.conf(5) is fixed, and the text now
  says that a path whose state isn't known yet is left out as well.

Left for follow-ups, as discussed in the v4 thread: resetting
pp->retriggers once a path has a confirmed WWID, rescanning the path
(possibly asynchronously) when its WWID changed, and a mode in which
multipathd never trusts udev for the WWID.

We've seen the problem once and haven't reproduced it. We have been
running a v1-style patch on our test initiators since then without a
recurrence, which at this rate doesn't prove much either way.

Brian Bunker (1):
  multipathd: recheck WWIDs of re-added paths with the device

 multipath/multipath.conf.5.in |  9 +++--
 multipathd/cli_handlers.c     |  2 +-
 multipathd/main.c             | 70 ++++++++++++++++++++++++++---------
 multipathd/main.h             | 13 ++++++-
 4 files changed, 72 insertions(+), 22 deletions(-)

-- 
2.56.0


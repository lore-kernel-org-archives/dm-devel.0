Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943151;
	b=VGsprtvvy2HSXCYMRmiNHjeZfoTbSd0Irg8qRV7aMNnnc+L2/zAOny/BXssMv9TwcVBp
	 1An+Hs8+MXyEB0YP7weSJ/LjelIy9n7atKioH4prtMcSs0Bc50ZYTZGn6O2rpPuLMolFo
	 SlHY2L7SPMGIgaMfodp5HHQyKC1KUgb7GLm8aqWYHHtdUe4ur0f2hT7Pefm+9AIQdTh3s
	 JAEce5eRzLR+DkH4fDF+TIBTYk2opbnCMv4lfjSbN92u1pwwRpBrcQqpMTxqn8bFQjo9Z
	 VhByvgpKTU5LbmWvFWoQBP2PwKoX1YFFL1psc20aN5oLHWMuD2Qb5q94NRdjjd5R4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
	b=W7F5z+SNEgPQ/8NdByTwxV58xfbk1LyFqNVtLCtTNqCvSMbx+1l3LPUCpBtr8hUomex3
	 v92U9SDG3DpUgY4dVmOX2N20CQVFOn7r318MQkvd4y1zayy6mWJ3V1DVPgxBlH0mtelRe
	 lgoVXu/5nsePcpTxpdnV4nM8NztRXt2k3p1M786vIQuQ8VXgQ9FcUmUXJ6AbCbPfW5Tjt
	 JEiS/6/AULR+M3FjbRgy3LEAXV0Cwb9cxYmYNfdRe9NA2nm0Nl1oQwB7zKAlR24n31tra
	 qXAfeSkjC78tzIsyLi12rNzdkxkKam27UBRND8bc7/UstB9V3XuVyvRpSGa9brzVbeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cMoCkO6A;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B0C606A31D
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cMoCkO6A
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so3753595e9.1
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943149; x=1797547949; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
        b=cMoCkO6AhTQaWijRwOR25t0f0EZ1sbyOW6bx0LvFjgdyOYgJIa2UWdKtU7czJeU4ek
         KjYhSjnKt//nGzS2hz3+m16ArBOSPQIKYZdAuWEFWTebNDyvzSOMVMqtcnULDcYhCuWg
         5qSBDGeYk5wxvc7fMXCZWPoGmjwiWOzfaQOCUSRznGESuv+bLeC9rtOb4bwEYu4M820p
         KZ35gTLI0Cu93/0vce0UH6+A8Y9ufWmehLEsn3uXSLCB3qp4E3LDIDl3AJ4CotZMTVFO
         DPtqXtR9oRkwAVHGN1uhtfazbBD4KiT1tKhsPZ2SK/9/ZbnOcL+jS4s2wkgrW1nhRskd
         RAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943149; x=1797547949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+iJ2xpm5HeMqvn19X35m8AJUo62H5ZnMNB3t+lbIyJM=;
        b=pAtbIk4q56zcFh0ZHgkrnCHvwaplrmU/VO1MuTnyeDJQCo0knSyxpV+JzUl1vFb2eg
         Grl/1IBrCgGm8ovK6ujf0ONfY+d+7swqKnZ4DvYjVzd82fbxuwgzOushhIt4K9V3uTig
         oeOPWLnqbb1fx3nd5KVA5pW2PUXOMrGeYYul43xL5PpRHVay56IAsRXSM80mRwelycZR
         7mXKXq3gSTHnPm72Zzd+Fo+oNOG+LfjdImsYWQ7sity/aZDXvciaHscvvk5zheZ79N2A
         czWAC654hiwqsTodlGplt/OasIonFbaRJYbcGPDOBY86A8bGuQfT0SD3P7cETstYK9E0
         3Flw==
X-Gm-Message-State: APuU4Z9C2VQZ6Unkz83qBRDdB7oOAK4eHL9JyQR1WpQpKOZt4uUElV0s
	RRMjl3KIIp+llfPUBDdfcmlLaLH6dKNrhkG52DHaw+gSA+FN3JOcrCFto4y3+Ysi+s2Ng8X1+/a
	HLN5bqrA=
X-Gm-Gg: AZFdTZcHFRPdSiHDJIbi1uQVqZk8RLuB53+lLJwMs76GhYtT7Cy2+aOXAv60cmXkyyw
	QMJUylTSgIm1A06A1qnUGpWCeRKhwH5acha5+S/hvOLyITBBA6BZDua7VAj29wm3i9ykJyRZmCr
	PaFC17SuP0BuHx9LDTDVNRCM7MYtS5W+JIEvQ3Z50Hk35shKB7weK55jLw7QChsywsxo1rZuUEB
	wGPXv00+N0+NFzsCvVIUGhkLPgWB/0GHL1rFzuePOGj1vDJRhkP007pSC16AcGZF8qhz5hCBKG7
	kww7VCC66/+tdcvWnwl9zJFf9Lt79tKcvL36CxJISeZogAZ7aI4SY9lTkPj9Fq94t7+wCKdPX53
	lCHLl4gwnCZbqBkXl7pGOYD02xeSb5803GzaWZGR0KtAa2ucarNWVEJMDKKcWBSp4fgQdVeMO53
	PkY4zumpfkDHO+gpcPO7g7tQCrCykb4PUW48IA8nytAHBtD/437mQGKL/UdR9lJgaUsP3xIfMov
	VNBydZfEEk2YmHzTKyt4IekfmjuBug1LxC7K1LQZU9rsRO2wq02hKDrmZd3RiU2HS95UxHsoB7S
	xp98qIzNQnOK3zhXSPJWzjwAmFwzo279CBQwX2xljMKwXwqGlk3ZFllZxhJFXIySa/n7jjHygm7
	mucdao6wOg7KGBf49
X-Received: by 2002:a05:600d:10:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bc27a08776mr11386315e9.16.1796943148992;
        Thu, 10 Dec 2026 14:52:28 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc28aef2adsm5403925e9.4.2026.12.10.14.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:52:28 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 0/5] multipath-tools: unmangle WWIDs if necessary
Date: Thu, 10 Dec 2026 23:52:01 +0100
Message-ID: <20261210225212.142006-1-mwilck@suse.com>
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


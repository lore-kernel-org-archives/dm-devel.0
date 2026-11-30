Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039557;
	b=1NoIJJqJ4EvP7fdY9gF++SaqpGpfh5H8GgmyZKmqy+hrot2t6b2rSSJuFdnfT8HT/vUe
	 jrUpHu446R/3I+DbX2TM6VvSV1grKGGSyIjJS7S4ZFGgTTNn+kjf6v7oeB4rOK5I9oT31
	 0qxPXOAI7Xj4n+Spicfz8DrH0gS+1y9Tf4EtkOcAtcd9FRGm4CDB4Y2HA7rvYiEhLiYQN
	 2ydVdl0OZZKxgF8pePjS2d6CLBDDxaSyXBY252WWIj6Sh9XgJo8pQoMvFmqRzbFi0hph2
	 DMcck3vtkgmfFhNTutt9cjnLobesJlLQ9xOLLV9MebrAphYsyr7Zw+jiIxpLR8G0cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
	b=VnehNolTe9fS9DZdh7lIZySufBFamxWFTxoQ8tUU8m9E4VmjVrhzLe32SyCY1Q4Cz9c4
	 0UXev92sKauGqjcvjoWDHLWA64DCJOVrD22NfC20INYzBjc1xGpQMc2KwVzk9tuyi/god
	 NLLQOdLr2KWXSyihXQqrwQei2iR/h4XwQpIPTo6PKzeCCm5XeTBoRPPruaP69cpORuw3Q
	 Kyr+IeIAT4jL7CT/wUKJLi+o1loXUqnjJkFVSJG3VQmFbnTlbCGDxTSo++34IzEiAb9Q9
	 siceMdwqrSefrq+4Q/5Uhbei95dB6rVjFIkP+o9lvWUrtMjwEeqUZmJPUnnIgQ/5A1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JngsUq;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A3F606A68F
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 11:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A3F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JngsUq
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so459111a12.3
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 03:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039557; x=1796644357; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=q7JngsUqEy9LPhp4lA3T1YSxtFAQwfRIbpdmiMoqrJuklTffddntp+MV2cfLSUo0EM
         VLt8ily3OOt72EKcebyccojdia0oLnx+jym8+WnPCDKGdeTkYoGQEdL0ip9ek+WXvVuJ
         tAo1kivV3EcKz6P7LLXaFqWadgo7jXbXlHjackduUgkrRh6eIwiPSlWxmmM/bmA66Nu9
         w9J+K+oVkfhKfdEVsSf+323PQQKpw2waRvPvX7WACZe7tJzNVArFwYnVmlXoHs+akftF
         L0xrKJzaeLdHzOVjB4jGKISUB1Dc4ZYDc6si47lvOXiernpy1oFYRYfKVdDY4TiwttNi
         n3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039557; x=1796644357;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=pvT3lM+HkOBLmkQrvS85mREdNuvqWRQ/YUe7DtYh3IFqzwdObw8705ANeh80L0pacr
         9GmEnXiAZ2xX0H7yxIdM63I3SSS8TB9LeO/a32N8bdJxFtnKk9dNvWoO3jUB4w0+dod5
         4ggQRxR4jk2dSQXye0F9Z7e3V9zoTr0mqs5Uey20z4hBDqAcNPcv6O9Gf61gl6spG7aF
         jxFg2aQ+WhdpBEKKNRGD3LsdFPlwTBQVVee9bof29dOUZi1L+hwxcuHNrJkAGd5xOyfB
         AnJAI5xV6QucADP8qefZstcAQN/3+/Z3FlJV1LPTCCeUBc2x5FCduEBHyXY6F2Njy3bN
         sxQg==
X-Forwarded-Encrypted: i=1; AL+hErHrujb/koopHVUzy4sH8Y2J7blhDGNulnoH7Dk6UgezbNT4QLNvj9CDEHe5O3WVR9LkjfWmzT5uuw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+jmShPYDLBHmhb8nQDsVLFX4CjzCtI++o95G2lSihAk5pz6J+G
	ykxP/sCUHsu9gHnsCqbPvVbpNGdGPZiqUnEcuSM9tobcrOI2neWw5wbS
X-Gm-Gg: AZFdTZcxkdyel31LLe20fSveU03fWtxKacw4rct4mB6uHps1FK5NeiFEgOCb7KiCJa/
	FYegqVbOm8lb18OwJcWEcdTmhFHqojC1HPEzqsa4Nf9zHxmpFeErBnUdF1SoFinl0EJqco918Wo
	2rBLDB1YqDWGpSRbrD/Yh/9XaNN0Imq7JkSefJkaZUHT3o+sLQgfkVSbGFv/TB8mpzJwvRq8XVN
	6zkMj2a3GtuCEJxNqJGjBQEa30gNNrVAhQlbgJ18FP/e3K8zgqS1VtJ8557OvZfIIqaFUfQLYlL
	emf7tS6G5CxyXn4bryMn4qYhVg4ERJKtXEiB5Gnxr3dYgz0U43xrBUysO9jQigRwoJMGuWEVnUh
	uu/DnfcH97v1yQCMfEuEwZv5HYiPmSGWkqP8IvxRRVZNJZjvEImaJeVXKasn4WCzNMbOeofZxk/
	6957hYYlpyTCG/ls+tzT/TNYAXxorCvQbgb0ghJT1eZqxISTyG2C5M52Vd0n5iiiTr5iPrgJ3eC
	MLqR0xkfmrfpcnBawqH4vnlwafFjB4m0nFNUsmIc3f+QVYcSVpyAaWKAarvjZdVYHDht05Ns3Ou
	9vR9lcdWkRJ3xo5ArEzNsGAjh52Kinp1sPpko95D3IBy79Ns/E+nFUyQX1TwiFpdRWBT9PM=
X-Received: by 2002:a05:6a21:6e4a:b0:3f6:5137:c3ee with SMTP id adf61e73a8af0-40145f24282mr51990451637.0.1796039556682;
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm18102619b3a.4.2026.11.30.03.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Mon, 30 Nov 2026 11:52:22 +0000
Message-ID: <20261130115222.174-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

I am reporting a NULL-pointer dereference in blk_update_request() on a
successful REQ_INTEGRITY read. The request flag is set by dm-crypt
"integrity:<bytes>:none" and the request completes on a loop queue that
never registered an integrity profile.

Summary
=======

On 6.6, blk_update_request() does:

  if (blk_integrity_rq(req) && req_op(req) == REQ_OP_READ &&
      error == BLK_STS_OK)
          req->q->integrity.profile->complete_fn(req, nr_bytes);

blk_integrity_rq() tests only rq->cmd_flags & REQ_INTEGRITY. The same
unguarded call is in blk_complete_request().

dm-crypt "integrity:16:none" sets on_disk_tag_size. crypt_integrity_ctr(),
which requires an underlying DM-DIF-EXT-TAG profile, runs only for AEAD
or an integrity IV, so "none" loads on a plain loop device. On a read,
kcryptd_io_read() clones the bio onto that loop device and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc(), which sets
REQ_INTEGRITY. Loop never calls blk_integrity_register(), so
q->integrity.profile is NULL and the completion faults at offset 0x18.

Affected
========

Same PoC (loop + dm-crypt integrity:16:none + read), KASAN, 2026-11-30:

- Crashes: 6.6.163, 6.1.193, 5.15.226, 5.10.275
  (RIP in blk_update_request, KASAN range [0x18-0x1f], profile pointer 0)
- Does not crash: 7.4-rc5, 6.18.65, 6.12.119
  (crypt table loads, 32 reads return, no oops)
- First seen on 6.6.144 (campaign crash 7b701911f170e96193541cff13ccd4729c7fc5b6)
- v6.11 removed struct blk_integrity_profile
  (e9f5f44ad372 "block: remove the blk_integrity_profile structure").
  On 6.12 and later, integrity:N:none also leaves tuple_size at 0, so
  the read is not tagged REQ_INTEGRITY.
- Files: block/blk-mq.c, drivers/md/dm-crypt.c
- Config: CONFIG_BLK_DEV_INTEGRITY=y, CONFIG_DM_CRYPT=y, CONFIG_BLK_DEV_LOOP=y
- Needs CAP_SYS_ADMIN

Crash excerpt (packaged PoC, Linux 6.6.163 #1, ksoftirqd)
==========================================================

KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
CPU: 1 PID: 21 Comm: ksoftirqd/1 Not tainted 6.6.163 #1
RIP: 0010:blk_update_request+0xa5d/0x1190
Call Trace:
 <TASK>
  blk_mq_end_request
  blk_complete_reqs
  handle_softirqs
  run_ksoftirqd
 </TASK>

A self-contained reproducer creates a loop device, loads one dm-crypt
table ("aes-cbc-plain … integrity:16:none") over it, and preads the
mapped device. I can send the Docker/QEMU package or test a patch.

Thanks,
Yu Junzhe
FuzzAnything <fuzzanything@gmail.com>

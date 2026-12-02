Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202922;
	b=PeIEty5xX6g+DbcVQ+me9PCmlkVZTf1o8Md0Ch95RCa791FI3EDXBdwSTRS1xnPe2Zs+
	 RzvW2fMTr3cR+/JexWq3TPh+YbaPGm/kitu8Kh22a99hA5BVnmeg1RFDdQCLzSwx/b6Nl
	 9L0nB8zo7ynl+5NSvoJM2YYLAie9X+qO0o2xi3w3WIAatdUQemJ7UB+WEieHYkjc86yii
	 JYei6O5/EAI3tp32Olqk7WH6IrS73KRxu5plPDd0xb+NNuSDWlqxptLD4ukC3nafnlBap
	 /PVo+JH09Vc5qdiLYtUhKV0xWnc13nVDHaQgzvURCi0RmrC5f1nJbSXLBJdiFm8QDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
	b=n9z1gkin7yp2O8UpxYk4SsNFfOkNdxqLvHuw4xPcMHlodgWNAT56emgjFtUOtIeP9Jp1
	 LRRuFGQJktXNrtv9yP3shbbiBt+1ERs9KDZf8itX1f60EF0q1MWQpskoGbqrZ4s0hNep4
	 RkPNPra+S2l8SkPZu+Y3HPyRtDSdce9uLuG8qA01HTRZcocrbWo9x6WwF+UYCSXO5vYSu
	 br7zIHsdiHTiwHlNpRuOXZCDM4eYCCYrruC+dKrLux9OxtwQDqtdQwrcxnVO7hcoFTLIT
	 xZHMTDDNruodZEEcbw+Acs1+aXN09aYb1piMpzBJSvC1sWSSKGX8kXL58jRkdZHWxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj2EVnHS;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C07606A327
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 09:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj2EVnHS
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b5ae415f7fso1031332b3a.0
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202922; x=1796807722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=Wj2EVnHSKMaYcPlrRjvqb0zQJUfILYxXHkqyPPGIFFK64jlg1V8IiPbCIEv3saD8R+
         hY7ACgga71QN78Itgbha7YWvpw3twbR4UVpmmJbnU/hB8YxABtgGRdsD5P62x0RhVC37
         jTQR2GWiBYG6VfzBc36/mC/GWrHdBbBcY0FQwI92Ccex5eBPWHBKNDrhScJcMu5VCXsL
         JhgfZRzFiNllM701DQI20TK2uUGo0EJBChM6KXb5EiBx5Pn6OnA0Rp7ZZhRZ5G8c2lUP
         q2fI0s+fMduAIF/1Ha6brOyTr1/Chvfl+Iap9QkxwakZXWtvy2cGgldURjCZ6ykXSeqq
         qINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202922; x=1796807722;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=g8aJnKPVGwfAJmuOts25Ud8+xCUAFbUfTc4St/5u5XkGv/6yWwVAONpU1Bmym32U7R
         Jh94BJYCG38AC14YAj/UqpqhB9IK38HzdTtTxe4jdbTFTxZ5v+VCkolRI4uFBT+UVs3x
         9Uy3iynoBuKSPweGSQijZAc6f5JoeNaYCXZmGHTJ8IyQ5/hCR4dBPy9ujXxJj6MluOWO
         mhDBuwyR1KPCgLbxBwGEmcY5x6BlmIC8Q8Z+8TfAINTs7qqDEK9LnnyyjqLP6DeZIvZY
         ahI7TTV2L66nc8BQ4MCk6z8RR43EutmA9Df4yrl7ZWo4i9iLoWi4YjeTLAQGlHSWUhUi
         CeCg==
X-Forwarded-Encrypted: i=1; AL+hErFiRkBKqXDrdQo0fuxetSgM9+DW1ZMzW2YUYEFjh30xp6lmmzUV3FlH7r0Pu7AwpnMydcq+DaUY4g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ghbyHtLjBov4dbjVi1ZPmNi5eHYvqEV7ijpHC2wsqdISAMcvw
	K8AfbvfF2fX0EV115lCEXsjUmOU1bSq+/0ETLlVU5yEOIdnKyXyXaJkT
X-Gm-Gg: AZFdTZepuy+Og4eTDJf3OdwFXZ1eorZooywKs8aqt6mko8w6d2D3g3Bus1cf4QmOgWv
	4nEKR7LGQadT8Comh5gNIWwNIhrd7Zvq10TLS7w6wuGDEe0TD4tVAUzLEAszm27M5LULh9YYTsb
	0XO1zyOjVC01UjPqzLUniW0LlEgAkU8JizAEhCKCrzy746Zve4JeBdhffKiKy2Hum9Hi4Pdfsld
	MPtjQoiEeNOEwOeIYu788WE7vKkdMpogKWBTCc3NkQL1E6JhscSgH7OBuNkFm7mhiNeF+CnPom2
	Vmgc7DRS89GyXQFGCFw+Zzvtte3VLgJhq3xPR5sCqYC4IVr+X3oJF/FkAjtGkPbX16kkz0JK8N2
	Ybeze3uvpNf7FVVc2vPtHeUXVpwz5u8vFS8dxcuM9xvys0ISHtq0ArjDHxdseVabTtHKcgbio8n
	7WdAhp4Gfw5EpXzuZs0IR+fz7v56LoWoYK2GAWF0a0JnWsWEMQB8c14mxK0jdMz3QuFD3XwEXgj
	SWhHdfgtBBQ7NXbbUplfBnq5Me2lhIx49IXtPRcSaZ/AoIAfM/gwvvhXuxcHPk11JsLKCsEN1f1
	L5MusZZI+OEcJo4fJQtMM4Ya2NckJjMSZIbSZ9gUcYagwTKXP6lCQE2UFwGCuLOrm20dA5Ls
X-Received: by 2002:a17:903:32ca:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f03f1e871amr657542705ad.4.1796202921704;
        Wed, 02 Dec 2026 01:15:21 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f070a12491sm174572085ad.8.2026.12.02.01.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:15:21 -0800 (PST)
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
Date: Wed,  2 Dec 2026 09:15:17 +0000
Message-ID: <20261202091517.367-1-junzheyu1@gmail.com>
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

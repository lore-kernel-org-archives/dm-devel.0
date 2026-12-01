Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099406;
	b=iA9bpvUEKgePVNgueSf79OiZPdA0FIPA4zbohYDrLcRiDdNXH9FGvx0Q1qvP7aguNTXx
	 mDLC/6Jjw0XrKr/V03CcOIP3P+9mSoWwyVaitYjk2zRZumpwJm3mhdsnEdcv4ktlkluRK
	 dPhBqw8J6du+V7N0nzZNybSg4iTfTR9wWYQXzH7IxsxwBMQesQfJso/M5g7NWsE6WAUJq
	 CZm7r3+9vmfk01SdJ4kvgUsXyIhjO7WZpm45kXEry/3aGwPqH12FU1vQs3txTZhiyvYoK
	 hUB+80a7r6Kqn4YOBHHMEutbmQrltSDo4+Wf9Qzn/2tm30vVrYWiJm1dWidx8rhczkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
	b=xVvDA/3SnJ8V0goudBzOzyYg9PT8HS3+cKMx1621wF1KdC15BB8Un30SOoScHqrqJqSs
	 MQ/bFjM1XwXXrardT8WHXRonODzQF0CSCt5qTWy7ko86+GfnOSriGHQ1dzmb1Kg552zS9
	 4QbQi750TQ7FveD1bwpd5uWnM+3tGNEilr3cKxXWh0qiH/AgyC7vwxFYAy4lkpjcfCgkZ
	 /24/qdOrQc1xnvD8gQ0cizM1lWCYPt92hDcpUlrabU3l+U9zUAmKWP19FdORBf/mQhwBJ
	 Bx0X6KS69dCLtcrYvfK/z4GzAVroHoMbDocd3o+sC8J+ZZVeUd+EcV+IZdoZUC3mWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKydlQAa;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAA6606A32D
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAA6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKydlQAa
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b77e464208so1116318b3a.2
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099406; x=1796704206; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
        b=PKydlQAa1sJ2ymUdWTkSxWxcH11YSLlLSXtUAZJkKN8j1e34wkSNMusDJ/pOxKd5z8
         SgZlyGQXKKUnjd9CXxBd8I/P/LUbhib5uy5hznDYD/+k4EIVP0GMr/z7Qy0WFFSVH55Y
         iRkFVWK6ZF4zGzGq1+drPKZvoUr+bJD+gxbiO3mTa9lkV6vqwVKoc4WypDTsL/36QOK/
         4Fca9XtaIIEL9KNdpPEYHK3uB82TeEqKF4Z69UkeQFFNItI8CgTRkemEwEJ58kIIY4Ta
         A7ZHzUys0NZOcGk3BR0xT23wqgKaui3cNzn7LI/VALl+6IMtWpQG26vuhQLGPJSOnnCU
         cJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099406; x=1796704206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
        b=ayBfWb3ixOGn9Kamt6hljoXObZnKg+uihaN2KS9l+rv2YE4Ruk1Fpcbodolhm/RnWi
         EvmICkRSqtWEhblcE0G/Cd1LVJ+FwGchX597ukZXlCrtEFr2kDRrwGy9f8ssKN+RCZI2
         s+J2i4QPQrYY+PHeCb+ollPxqDwMz0n/5RybHOECXVzFTa1e7OBhJlSCC2nNXWrP0R3u
         1AFOiiluoFytGCwo9IdbpoJexsGyYH+2+6SWGNlVQb/kv37CbZ+WYJuJ7DoAKicAES4/
         SvogYiOgm7Z2bm3N17FCvyayqTtJTuQPyS7TqvdAJD++l2ld2KsXXVude1o/KeMK7tsh
         PH3w==
X-Gm-Message-State: APuU4Z+SsIJG1LJ8bGXB0pjrCOn0A/XAzSLX4xiINF6KBaTK3GDFqcWF
	I+EFWw4gRb9I/SAm0i8g73vYNXsS4RUlcwJ/oFxphdO1Dj5yT0v+6yL1
X-Gm-Gg: AZFdTZf987bQvmYbGlrPf6D9Nx3t1C+mua849rgKGjn7FLH4kyD8ZPTk1Acb/0Ag+24
	3jZ8GL+1Rh8tqad2X7pWaICZbBkz1xuIB1cKUYPS5JLV5eX7pB1PqMb3F2Evt0I2KclMNzd3Xks
	fug6m7he/NgWGlOjUansYyJj620ZDmcUF5ZyqKygMO5ovpJ+Wm36AhqkL0Ka7WS7E3YEhOx60ev
	2POYYfAn9WUFhysurAfoyc7bw1bhJah0FglFKq2mki5aI3TfhdRB89WK8MEpF8GEmnkqLBAOBF2
	zWXGIBV8/bmiFAKD3G1nVG4ETz9kC4PZVsWbOQyt+vvsPrd6NgKEIGtFSiqSD1Z7r7isksCv+C2
	+tuyeGzOaw3hazMhK+XEe4Bxc9CrzPlvng8j7kVYYjq6TfR9qeLfShndGfQB05cO84tBBrulODN
	KioxbEO+oPbShDq7RBAYPKsEVK+RJP8f47lcBM6j6tPQlW92k62B7t4acjnS1SriD8jNJ0lYNum
	uq2E6cXbLYmk2ro3u5XshrCRUhD/88ZTQZD4Y5I8c+DwUKOVF0wqmxTmtaovBAeaAlTe0zlun6f
	Sc1UcyQRThLzcHpgd3z5KU3ndOJ7YyoFYKTkQUTIFbRffe543A==
X-Received: by 2002:a05:6a20:c10:b0:3ed:b9c5:df15 with SMTP id adf61e73a8af0-4014aa6ed25mr45415309637.1.1796099405736;
        Mon, 30 Nov 2026 20:30:05 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm19246647b3a.42.2026.11.30.20.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:30:05 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] dm-crypt: eboiv/elephant sleeps in softirq with no_read_workqueue
Date: Tue,  1 Dec 2026 04:30:01 +0000
Message-ID: <20261201043001.269-1-junzheyu1@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello,

I am reporting scheduling-while-atomic in dm-crypt IV generation. With
no_read_workqueue, a read is decrypted in the bio completion softirq, and
crypt_iv_eboiv_gen() allocates with GFP_NOIO.

Summary
=======

kcryptd_queue_crypt() calls kcryptd_crypt() inline when no_read_workqueue
is set and the caller is not in hardirq and irqs are enabled. Softirq
completion matches that test.

crypt_iv_eboiv_gen() does:

  req = kmalloc(reqsize + cc->iv_size, GFP_NOIO);
  err = crypto_wait_req(crypto_skcipher_encrypt(req), &wait);

GFP_NOIO can sleep in direct reclaim. crypt_iv_elephant_gen() calls
crypt_iv_eboiv_gen() on every read.

On 6.18.65 the hardirq fallback queues that work to system_bh_wq, which
also cannot sleep. A checkout at v7.1-rc5-6-ge8c2f9fdadee still has the
GFP_NOIO allocation and the softirq inline.

Affected
========

Campaign hit on Linux 6.6.144 (KASAN), crash
70886c5a803fe30fe412ffc7b50c4ffa50b9a801, preempt_count 0x00000101:

  BUG: scheduling while atomic: kworker/1:1H/69/0x00000101
  Workqueue: kblockd blk_mq_run_work_fn
  schedule_timeout
  should_reclaim_retry
  kmalloc
  crypt_iv_eboiv_gen+0x1f1/0x780 drivers/md/dm-crypt.c:762
  crypt_iv_elephant_gen drivers/md/dm-crypt.c:1038
  kcryptd_queue_crypt
  crypt_endio

The same kmalloc(GFP_NOIO) is at drivers/md/dm-crypt.c:762 on 6.6.163
and at line 786 on 6.18.65.

Reproducer
==========

On Linux 6.6.163 #1 (KASAN, 2048 MB, 2 CPUs) the same warning printed
from ksoftirqd while it was running BLOCK_SOFTIRQ:

  BUG: scheduling while atomic: ksoftirqd/0/15/0x00000101
  schedule_timeout
  __alloc_pages_slowpath+0x13c0
  kmalloc
  crypt_iv_eboiv_gen+0x1ea/0x740
  crypt_convert
  kcryptd_crypt_read_convert
  blk_complete_reqs
  run_ksoftirqd

That offset is schedule_timeout_uninterruptible() in
__alloc_pages_may_oom() after mutex_trylock(&oom_lock) fails. The
program loads aes-cbc-eboiv with no_read_workqueue on a loop device,
mlocks 1100 MiB, and sets min_free_kbytes above MemFree so the eboiv
slab allocation enters the slow path. The OOM killer ran in the same
window and held oom_lock. The campaign hit is the other sleep in that
slow path, should_reclaim_retry(), on kblockd. Both sleep from
crypt_iv_eboiv_gen()'s GFP_NOIO allocation in softirq.

Yu Junzhe / FuzzAnything <fuzzanything@gmail.com>

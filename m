Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387396;
	b=a+NNbGDWIaHCiC/2guaGPzBNBV+7zPEVh2W7eETgkwW/cRtUCX5sg8VYp8sroDaDdzJq
	 drLtjy9y99mSfY3Q+4WLzMOBW42B/+fNh2yWGwSTrph9Rg7KQ/whGQc3Crhnn3sD6F3TE
	 NYvur62G+mc3Baplt7cgCrb1ub7fgnPzbsNQ/4Q563EVu5NCz58kR+b6+H7bO6cVMrqSL
	 NMSiJb4HlvNhHe9d0GtL8BWw+7Dc1cTAHM+tveK5BHG7eLIb1JXmezjY4ttkYu+s3MRCI
	 rdrixzE9s0JV++ut7Tj+BVTEQqeAXm+VeSfJB0A/yciuShg5B9UEHbt+Zo8b7rcAFnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cU6ZbscVqpTtuSQ30nlv0xyEZJbTU7NRat/pBLEyveQ=;
	b=JvWIpf7HU8oMM/IrGip8ahnGR6ilztFq2vAhSi1y8BEOpyjGCE87Tne3KvjIf+dttdB7
	 THzLIWil7XsFXYHOOuct9m5YIBmkhICkCqlhzaBGMQqEDQ/HtcDkIPUkCx0Ox4WDBfM+e
	 i92iSJlTJREDf9cBGnmhf2ga9X39Go9He6NdtRrXfbUoVb8MeAAHMP43PzZ6EyUpiCNQQ
	 /Ri8KAYTFcmDS+SO1CKSyBLM0hUxpNZHzrfjaR5+VKUb/Onnel1dkgtB7UEkcfQXIyYJH
	 VDArFaGoZJPfRJwGpByT2ttEoxRsK5a/nd811b9VpfT2PBbnPKTuVDRTeCBFKkpp/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaqvDdUH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0A3606A31A
	for <dm-devel@lists.linux.dev>; Sun, 27 Dec 2026 16:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaqvDdUH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so7943182eec.1
        for <dm-devel@lists.linux.dev>; Sun, 27 Dec 2026 08:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387395; x=1798992195; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cU6ZbscVqpTtuSQ30nlv0xyEZJbTU7NRat/pBLEyveQ=;
        b=GaqvDdUHzxgDbPeBASIp8usHWmhWBiKcvYt+jj3iehL3kGn3poQX10hEqAuZrzOITT
         nK2oqLGD6K7p21i2oaA643o6ZNRtSgDsfcJ6IZW9r1NOP4vTLgX5FfLYIYHa2+ej53au
         zeRKzmWLYrcHj5CAlsnMjaGIKbrlXo2U8KFUiQaahZEi+Ed5cGLt4jxU3HO8216HH5rU
         aWCRYTTdEsVDwpdMyl7qYcn7INaGpkZvTjT18yUzstAbYQm8WS1soytUxz66PGz4RsPO
         5tb9+ldqifBGzmf+x51Mz2F010iy9kodifayNUM7qu7LQv2seJm2K/S07mMqn5SM3zhK
         Xbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387395; x=1798992195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU6ZbscVqpTtuSQ30nlv0xyEZJbTU7NRat/pBLEyveQ=;
        b=Mc+rdyDEw3NlJGF1GSd61YSxwAtkF4LXO06r4b/sE25YSUGkL2w4ZMy3C644vp3mUW
         BUR53/1gYcaAr3BP++NgsaFZObG4mEcFiEu6UL1KDovt39i85j0vKSnxM+8ZJKWztSsI
         cBSrm4M4JMDWKJfS47xA8NmKI8xkMTv5lmuDfI61jHcxQwjAsobhcoOU6XHSJ/XNuzjI
         bKRfVzW+b1qHwrqcQPZlYqb9V8zrcg/o3/olyvujHGtHtvsSkJ/scM/+wPef/etrn/u8
         RTmP2hcfmO1Rr0MxafBUQUuabM3MoB10UX+T1xlUHGLzbrGz7e6v35AEnlZDi0OkGaAL
         Ri4w==
X-Gm-Message-State: AB4q+uHXyPFib+Q5QSP+5Xx2l3e4ejZhag482p7TOnnLH3iaWsklGzKo
	pg7mdGwZjH67Pvdbh5ut15kxZC4+QFbGtttnxQjNDSA+nUuwSj4Vtl62
X-Gm-Gg: AZFdTZdwD1A4+fvlq3Ty4aqg2dJVxcx+ygjjyky+AhRxw54uFxCtgv9LWtajA8W0w5X
	YJvHaVoDybFDQhSOcaL6N6wFHz6jpaXxpxILzt8yPklcoxj6AOu3m8rovJmdTRL6CnUlzUHwGUm
	pDX5q7wawqiNHlo08LH6w0Pjs+s4QMhbqkhlVuqeDCgKaEE/bNyaK+adBm2jg+bxQ3xfGjooLAb
	IKWFWveAIeZcp8VOLWmLVYRr2uq4RZKilp8H1NmdkGzPo4Wm7iUneCDlnGqnJR7YClNrvspSBYj
	rHR30sKmRdIKuq6avcRF44GGt0fJANhrI68DsO5y36caKjxosDgopKdf4NxAzTOy00TDsv3P1Hu
	D+Q+j5dFjneDg5uhiO+gXSb46hPRWEUOaCbO7ly3wbBpvnZac8ihHSRmCl6aE41AOciGJnYnKfD
	woSe93gwE82EarWJW/n/JM8gs4/JlLg6KFxF0+OQSzjqDnfRBn1Cj244wMOD1Jzk0anU6pXiWqU
	JtHQt/vjI7bwELv9cM0cleh7R71sVofnURJJdA7MULSp3Ms39OctaJQrCcP6N6oMtWwknF8lEGr
	ZAzB6S4o90vRKIA+508kWV8ThDdQ8P8iNEipH+IeVbCFP5BvkFM7hQzOK6B5dqM7UB8wG8LN9t+
	2v0AO
X-Received: by 2002:a05:693c:2d86:b0:38d:5509:3528 with SMTP id 5a478bee46e88-38d55093983mr436002eec.24.1798387395303;
        Sun, 27 Dec 2026 08:03:15 -0800 (PST)
Received: from localhost.localdomain ([155.69.193.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm34751662eec.11.2026.12.27.08.03.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 08:03:14 -0800 (PST)
From: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
To: mpatocka@redhat.com,
	bmarzins@redhat.com,
	snitzer@kernel.org,
	agk@redhat.com
Cc: dm-devel@lists.linux.dev,
	mtsai@redhat.com,
	hexlabsecurity@proton.me
Subject: [PATCH] dm array: don't BUG() on a wrong nr_entries when resizing
Date: Mon, 28 Dec 2026 00:03:11 +0800
Message-ID: <20261227160311.79912-1-ianwalls0903@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Commit 296578772308 ("dm array: validate array block headers on read")
made array_block_check() reject an array block whose nr_entries is above
the capacity of the block. The check does not know how many entries the
array has, so a block whose count is within the capacity but does not
fit the size of the array is still accepted. A resize then passes the
block to fill_ablock() or trim_ablock(), which check the count with
BUG_ON().

Activating a dm-cache device with such metadata and a cache device of a
different size crashes the kernel:

  kernel BUG at drivers/md/persistent-data/dm-array.c:203!
  RIP: 0010:fill_ablock+0x331/0x340
  Call Trace:
   grow+0x563/0x890
   dm_array_resize+0x1b5/0x290
   dm_cache_resize+0x392/0x710
   cache_preresume+0x3d6/0xe60
   dm_table_resume_targets+0x17d/0x3f0
   __dm_resume+0x22/0x1d0
   dm_resume+0x21a/0x2e0
   dev_suspend+0x719/0xad0
   dm_ctl_ioctl+0xa0a/0xe40

Growing an array hits the BUG_ON() in fill_ablock(), shrinking it the
one in trim_ablock(). Dm-array does not write such metadata, the count
has to be damaged with the checksum still valid, and activating the
device needs root.

Compare the count with the new size in grow_extend_tail_block() and
shrink(), where the size is known, and return -EILSEQ like the other
header checks do. Dm-cache then aborts the transaction, sets needs_check
and fails the resume. Other wrong counts are still accepted, since
arrays with them can be resized today.

The bug was found with test programs written by an AI model, and the fix
and this description were written with an AI assistant. Tested in a
virtual machine on x86-64 with KASAN: without the patch, growing and
shrinking a cache with a wrong count crash the kernel; with it, both
fail with an error, and a cache with the right count can still be grown
and shrunk.

Fixes: 6513c29f44f2 ("dm persistent data: add transactional array")
Cc: stable@vger.kernel.org
Signed-off-by: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>
Assisted-by: Claude:claude-opus-5-6
---
A reproducer is available and is sent to the maintainers only.

 drivers/md/persistent-data/dm-array.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/md/persistent-data/dm-array.c b/drivers/md/persistent-data/dm-array.c
index f1afbb89bce6..2efa051bf093 100644
--- a/drivers/md/persistent-data/dm-array.c
+++ b/drivers/md/persistent-data/dm-array.c
@@ -528,6 +528,14 @@ static int shrink(struct resize *resize)
 		if (r)
 			return r;
 
+		if (le32_to_cpu(ab->nr_entries) < resize->new_nr_entries_in_last_block) {
+			DMERR_LIMIT("%s failed: nr_entries %u < new nr_entries %u",
+				    __func__, le32_to_cpu(ab->nr_entries),
+				    resize->new_nr_entries_in_last_block);
+			unlock_ablock(resize->info, block);
+			return -EILSEQ;
+		}
+
 		trim_ablock(resize->info, ab, resize->new_nr_entries_in_last_block);
 		unlock_ablock(resize->info, block);
 	}
@@ -549,6 +557,14 @@ static int grow_extend_tail_block(struct resize *resize, uint32_t new_nr_entries
 	if (r)
 		return r;
 
+	if (le32_to_cpu(ab->nr_entries) > new_nr_entries) {
+		DMERR_LIMIT("%s failed: nr_entries %u > new nr_entries %u",
+			    __func__, le32_to_cpu(ab->nr_entries),
+			    new_nr_entries);
+		unlock_ablock(resize->info, block);
+		return -EILSEQ;
+	}
+
 	fill_ablock(resize->info, ab, resize->value, new_nr_entries);
 	unlock_ablock(resize->info, block);
 

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.53.0


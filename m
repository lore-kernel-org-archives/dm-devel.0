Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655384;
	b=O4OZnQol7qnVBOrDBTrbG274Wl+1YwQQHuTeVCo9q9Decci8wY/z9AqhCWYLCJxiKzrC
	 P35QyglAQRcNqTKtHzGSY8Try32HI2L5SHGmK6unOfTfc4tH76lqUyoGG2tJ7miY19XA/
	 f/+dxMsv1hWB6YkTd2mwOKa0LsMpNL5CmCBQ39kFP+qIxBMRY14eEwrgIUGNcR5Mh24mf
	 g4arCMxbezeYJb2KP6wv07r8EOZOWXkkwaCm+a9nYRbi9skxNsoaDMBYIeiGM1rcyy5NZ
	 BdRhak/q1vmFjMyPlxVojnCps/m+HrpLKRNkOpWFBLTEFaV7xeVloE1vhQz1wu3weEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P5gGgXvFXELy3Fs6AFBz9I3uPfmrb3mQ7DvnZ+opB5s=;
	b=I5YPLIJfvLLpm8nLJYNsRw6r8GOAlRVL1ysIZuaUfeDmWex+h6rc3OBdPIkZhvQ3wGP7
	 iWj7mwf11EvxNBmr6NAwTwGGoKfcsZIV9qZ4TfqGs/JkkCKv+IMMxOarR01AayeDdVhMc
	 2jiK1tURFma0xG8KvpRTNg+kJdSmIP7i0/zz64dpVF05pCTCSSTZz69t+BDbOXlTkQ+d2
	 BmyTw2daE0tnrE9qDaTk+CDw9bjqeRsxn5b1nqkiFas8l63dG10rAVzW72nPGATwjR/lo
	 mMMvWzGerAFGXCEcGRKBq9mJwRiWZYzX7/qnPryOkxSswqbFdWyeKZ/SwHneejBpuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qH/PMHpy";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD84606A31F
	for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 18:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qH/PMHpy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13948693eec.0
        for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 10:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655383; x=1799260183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P5gGgXvFXELy3Fs6AFBz9I3uPfmrb3mQ7DvnZ+opB5s=;
        b=qH/PMHpyikifvVExzQSZVWJEh1oM0TvutJVcPI724ugp0x2ZzvjA2fwIuL1ejTl9Lm
         6y8fryBiR/M+wHYHRRrFir023uReVjyqhc2Ciswzg8Up8yZuXutfYtGYt04Am9k57tQK
         vneEDbNEAdXqbP+71EmJHAE3SvtW89FSFY32bkv+EGjaPxbOyw2/lLfL3Z0UgubKQaze
         Vx25BPA3P7VVi8/nq4zkWYsSvVYDnhcuAs5CcDPFrPI8JFUTbo8FhTKQ1FfePmCoCbh0
         lDyImPnJohSvQOxLf+KvN26ea8BjkiyJQiEg9yYjvg3GE0kmLd3A+P7TQPF2yLkdshjK
         ZLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655383; x=1799260183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P5gGgXvFXELy3Fs6AFBz9I3uPfmrb3mQ7DvnZ+opB5s=;
        b=hghOYqPCJyma4t10hleRajf5zPHIJiaiME7N7YgtOSZWkB19v/bFxVx2/X9xRWUUze
         UdKRSCXYto2uKvj8BmqaibrY9EZvfaCi9oObQM0osi+NGPO9ouan1MauXzpoeefgMF1J
         xKyRoH2/IReEysqUfo9uSaaMIFvr7YIrrSywGAhL1YJb9FBxccTgq/Ne313UUKMHJMti
         O5sYr7JHf8o4SuwwVKWSKigR63qkQO4Lx6rZ6EGQIqL2tlJ6u2N71IKYON/iotl6DaIY
         rZMaa1KlHze10qVDqYA+Zw2WHNvw5UmIU6gu1I368HCATYr+t5ZkobOld9LoqABiaj4f
         mzcQ==
X-Gm-Message-State: AB4q+uEj79QGGf6h8GHaoR46Wchrx9I8qdx6IemjLWj4XeYlecfxQcBg
	1DSwRJ5dzgrmif15Q8Wv+gPar51gBV50jWm7x8X3Cs4sSTwbxnjsAhF6
X-Gm-Gg: AZFdTZfqis9JOpCA99yRPDpDGisE7dx+1Ngk+nJ9TooPsP0nKX4R16bpa+cuTBDQ8Lf
	lvng0wAfZawIyo9EpBUfKvCpsx3oI5mSMY9A0TotP4LkudHEqm/WVDZi4AuHOv/RRE1Dvea5wSs
	lPyMA7fu9WUbjMgSPWv/7ub0Mf2be02x8tDeQ0QxaPANyiqxwcDhej8vwbWE6YRghpDuunr/l9V
	RHCSYv1Q6YfIkyjU6yidOII/rd88IcDvKTYZcxP143A3AN7F5A1HQmcTX+9X5wvhqkcHj27vnYA
	66tLvLKc9hEOKSjYy3mCK+Ke/5ZwYon8dmFQrDoIPKNdPXk116cn5qVXj00UENWsVjKsEvuZG6k
	j7CLh4Fhj6Uv2nVj4IkOFLHDnAaR5WNsZG/KizXdr+stEIm2bbpB3Yx9WKLxFrcYMn0Pc2nbiAY
	FvZmrmbxUeyViO95XSqwCKaN26ZA1nH/+cbr27XSirQ3vL7w1L6TZsL8HJg4qnPayGBtOg3YWli
	rb+dUul7TGyf78IXu4kv28I98op22s107wbHK7gJangkDU+po5dPbiTqQXe+IFjhLNpeR1LdwUj
	NG4GuyR6ZiOyaQyExJijUJb5dbuws8rqs4GgnqUoEGL5PEpqAWmPD67o82Cfd+qXZYcScI5Ch63
	sJrn61A==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr40767507eec.5.1798655383061;
        Wed, 30 Dec 2026 10:29:43 -0800 (PST)
Received: from localhost.localdomain ([155.69.193.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm75216969eec.28.2026.12.30.10.29.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 10:29:42 -0800 (PST)
From: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
To: mpatocka@redhat.com,
	bmarzins@redhat.com,
	snitzer@kernel.org,
	agk@redhat.com
Cc: dm-devel@lists.linux.dev,
	mtsai@redhat.com,
	hexlabsecurity@proton.me
Subject: [PATCH v2] dm array: don't BUG() on a wrong nr_entries when resizing
Date: Thu, 31 Dec 2026 02:29:38 +0800
Message-ID: <20261230182938.5859-1-ianwalls0903@gmail.com>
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

array_block_check() compares nr_entries of an array block only with the
capacity of the block. It does not know how many entries the array has,
so a block whose count is within the capacity but does not fit the size
of the array is accepted. A resize then passes the block to
fill_ablock() or trim_ablock(), which check the count with BUG_ON().

Activating a dm-cache or dm-era device with such metadata and a new
device size crashes the kernel, here with dm-cache:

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

Compare the count with the new size, which the resize code knows, and
return -EILSEQ like the other header checks do. Other wrong counts are
still accepted, since arrays with them can be resized today.

Do the check with a read-only lookup before the resize drops or shadows
any block. The caller keeps the old root when the resize fails, and
dm-era does not abort the transaction. If the old blocks had already
been shadowed, resuming the era device again would decrement their
reference counts below zero and fail with -EINVAL.

The bug was found with test programs written by an AI model, and the fix
and this description were written with an AI assistant. Tested in a
virtual machine on x86-64 with KASAN: without the patch, growing and
shrinking a dm-cache or dm-era device with a wrong count crash the
kernel. With it, they fail with -EILSEQ, for dm-era also when the same
device is resumed again, and the era device can be resized after the
count is repaired. Devices with the right count can still be grown and
shrunk.

Fixes: 6513c29f44f2 ("dm persistent data: add transactional array")
Cc: stable@vger.kernel.org
Signed-off-by: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>
Assisted-by: Claude:claude-opus-5-6
---
v1 -> v2:
 - Check nr_entries with lookup_ablock() before drop_blocks() and
   shadow_ablock(), so that a refused resize leaves the btree and the
   reference counts alone. With v1, resuming a dm-era device a second
   time after the failure printed "unable to decrement block" and
   returned -EINVAL (found by the sashiko-bot review).
 - Use one helper for growing and shrinking. The counts that are refused
   are the same as in v1.
 - Test dm-era, and shrinking across several array blocks.

v1: https://lore.kernel.org/dm-devel/20261227160311.79912-1-ianwalls0903@gmail.com/

 drivers/md/persistent-data/dm-array.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/md/persistent-data/dm-array.c b/drivers/md/persistent-data/dm-array.c
index f1afbb89bce6..3f14927a28c6 100644
--- a/drivers/md/persistent-data/dm-array.c
+++ b/drivers/md/persistent-data/dm-array.c
@@ -495,6 +495,36 @@ static unsigned int total_nr_blocks_needed(unsigned int nr_full_blocks,
 	return nr_full_blocks + (nr_entries_in_last_block ? 1 : 0);
 }
 
+/*
+ * array_block_check() doesn't know the size of the array, so nr_entries of
+ * the block that a resize extends or trims has to be checked here.  Call
+ * this before anything is shadowed or dropped: the caller keeps using the
+ * old root if the resize fails.
+ */
+static int check_nr_entries(struct resize *resize, unsigned int index,
+			    unsigned int min_entries, unsigned int max_entries)
+{
+	int r;
+	unsigned int nr_entries;
+	struct dm_block *block;
+	struct array_block *ab;
+
+	r = lookup_ablock(resize->info, resize->root, index, &block, &ab);
+	if (r)
+		return r;
+
+	nr_entries = le32_to_cpu(ab->nr_entries);
+	unlock_ablock(resize->info, block);
+
+	if (nr_entries < min_entries || nr_entries > max_entries) {
+		DMERR_LIMIT("%s failed: nr_entries %u not in range %u..%u",
+			    __func__, nr_entries, min_entries, max_entries);
+		return -EILSEQ;
+	}
+
+	return 0;
+}
+
 /*
  * Shrink an array.
  */
@@ -505,6 +535,14 @@ static int shrink(struct resize *resize)
 	struct dm_block *block;
 	struct array_block *ab;
 
+	if (resize->new_nr_entries_in_last_block) {
+		r = check_nr_entries(resize, resize->new_nr_full_blocks,
+				     resize->new_nr_entries_in_last_block,
+				     resize->max_entries);
+		if (r)
+			return r;
+	}
+
 	/*
 	 * Lose some blocks from the back?
 	 */
@@ -544,6 +582,10 @@ static int grow_extend_tail_block(struct resize *resize, uint32_t new_nr_entries
 	struct dm_block *block;
 	struct array_block *ab;
 
+	r = check_nr_entries(resize, resize->old_nr_full_blocks, 0, new_nr_entries);
+	if (r)
+		return r;
+
 	r = shadow_ablock(resize->info, &resize->root,
 			  resize->old_nr_full_blocks, &block, &ab);
 	if (r)

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.53.0


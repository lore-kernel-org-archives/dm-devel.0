Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340394;
	b=drzVmL45hUUJbfnXrvEUEQPaoD5vYXa+XICeGzEMkogPq6RMgUUjcdIPTvCxUzasvy5E
	 /jQBHPFn2pMDzr26h4JjEdTnht9AQIrGlLMbNKwKezGezbdG5a2PuUvttMpZed2FxEBsG
	 TeGR535dpHW+Ssd8US3DW1NCoIluahpxLoL3PNrEsfEVaNpZXWl+6giSC6FXIu3a6FluI
	 EW+WOgEeqH5y5GWVlWMf5uqiY02wgQ7JDlhdqeL1m7USlW2QQBOaZUzKEHm0fxrFEFfFe
	 oHTbqt8CIAvT4PWSEMJvxqC8+gI1qHCy8fKqA7WfDfGYqCLmrz16GbrIi03blro1NaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjcN0C7GiknkfnUQ5sl7WIeruMQRVm+gyWcAznqf7sQ=;
	b=vnoFqMous55EBMwmDcH4BqEbxZ8N7YQKmXSgvmHfAgTDBgehnsqPky5j9iiCgbv2OuvP
	 CDsPUsJ0aP6I/8VC1cR8rF0uLJxEh9TiLklK8ZMpqWMdVT7BdXiV5EH4P78clRrWzerRg
	 eqnELQtx9RM/+ixDc6wg3lkD4gM/FhamUo/leu29Qb8kTZJN2bbXBCcRAVws6pNxITZzP
	 GGVQyj2t9O3ZOG1CaK8kdH0hEPfDcnvhicSVRZnsOKHUqeIlzTnjpcZOL4YrYDMrYUnPa
	 5IBS6gP9/zD2zujOMXqJ2LhBAFMoAWp/puNMZF80eixOvq+KXZM4GnPAppJnFezauGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1pqQbvu;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7F5606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 13:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1pqQbvu
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso368601a91.2
        for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 05:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340394; x=1797945194; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjcN0C7GiknkfnUQ5sl7WIeruMQRVm+gyWcAznqf7sQ=;
        b=Y1pqQbvuCJNiHIH4iwDOczN3F9zhfRcVxDhE4dNb0ICDVoi4ncGd58QRJB1SWOpfY4
         V8pM76Lo2TZ9FtpnOL5iu0W9GnZ4pVvCY50jYICdXXTSp8pbbcgImOmkWukgN+Aj8xLE
         D6jsj+FGcjOfKMM6gfb197x80mbmWNQ4k40Fwd6/mWIPdDAj4zcvJkTqBZ5HeFQ91UF6
         eI7zqcBrLyLkqzFJ3ViwhVSu1R7g8OtcE58GO7t5HTOwO30rqJckZO36E5VOi7wec9oK
         AAaRQEW+W8LtSvPtzNFUlpU5qoTKxH2tkdK40RDe6B/XQztH7ptgogeqiSK7O5ALYiRg
         IZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340394; x=1797945194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjcN0C7GiknkfnUQ5sl7WIeruMQRVm+gyWcAznqf7sQ=;
        b=SfUyPdl+rxrc9iLiLn0w6ckbE1U02GfgIbzIHKt1uqzyTczYoqqMyO9cv+FTF2AnrZ
         gzPATjyJaUBGBWTbty2L5asZD0Quus2d1liw3iclF8BD3WZPL6ANeEBlFSw0P5iL8o3A
         0JJELkcve3ivoLhtAiuJPTlKeloeZCKwBZZyomCpaYjqTXbnyB2qkEtFnHt2iBqHRU14
         H3LcrssCPviIjM7NbFBmLdhx8l99fb6r2EoySCpFCB5MVdYT7zCUXZ79uYVN9syORSNb
         s4o7ibVfMRVlYvU88kMeE65TIEqmvVMVT6hRqMqEwOFtFgFoEVr6M7FFlAvs8Q8iVLJ7
         18CQ==
X-Forwarded-Encrypted: i=1; AL+hErFjd7y47B61UcwDG517KBNf4mzFLZuLzc3/KTishNzq0eHc+bibHKW6jZyxLTRV9/akPgulcqgRKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAU5qx8qVZWeuMKox9dB30myughxwvDUeP+ulIqANaS2WITjCF
	UHllO/L+j3exCPBwjU2JVEHiJNZhd9uGJyRUhWttDVOx3Yp/9quahp3o
X-Gm-Gg: AZFdTZfeEe8AuYQqq5qoqAQxGHZa/Y3WGT9FFXNfr4ykQIr7Dj+tknrsMiV2xZKFiML
	07HnBggVU2JWeX5Wyt1OQz4hBy1Kenr5/em4Rn8af9kY9JX11ytbrKGReCUf861CxcZ+KZACZBk
	44Uw2pRFNyJbRi+HsuGlRI0ryewYZ4W8eR8QGc+yo8HE1syMQ6A+weIvXY/sUH8YBVMSppr7bqv
	F/PQWplxXzO66pjxdAltaWOcS6rOA0sG8QvKgt3mpoOoxkDHJLlpxP8CS+8P41AXJRn5Zo9Lcr4
	U9aNxCHIazC1G+J+azLb68gZmLfWbbdHVKTY4kUBub36bABp7H2W/w5FxJ0+lv1rND91XyGhsL7
	arJbRWeH+Ad8/4crQX2o5mIMh44+9kt35L/Gg4OerRaBWsxu9bsLRJ3stZGPuKe4hj3b56Ybee+
	Srh5frkSFUBHTKjfzDWnNHVVnKycr9bKN7tctLRFZmjcWso2ynn+mmRoPKPlygQd/kTlRCvJjt2
	cQNaL0cTpH36+ldLnVFmUby6bdlUlKibY7PbpRYsiNBR66nDZMr9yhkj6G7AVKf6gfY6EL5JnZ4
	pVk8g/CXPrfTM7kOnOQEvhCF9sjyna28K2NoPfTvRABlRKz31RO3/JDpibYHJnmwOQBIDaH/cTK
	l87bJPcYLNQcDEn5a3UPSCVqUgVKI43TVrgXHG2RdCm1Ksby067s=
X-Received: by 2002:a17:90b:164b:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b8ea00e4d8mr6967843a91.20.1797340393637;
        Tue, 15 Dec 2026 05:13:13 -0800 (PST)
Received: from bj-kjy-standalone-yangyongpeng.mioffice.cn ([43.224.245.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3978394a91.5.2026.12.15.05.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:13:13 -0800 (PST)
From: Yongpeng Yang <yangyongpeng.storage@gmail.com>
To: ebiggers@kernel.org
Cc: mpatocka@redhat.com,
	agk@redhat.com,
	snitzer@kernel.org,
	bmarzins@redhat.com,
	dm-devel@lists.linux.dev
Subject: Re: [PATCH v5 5/5] dm-verity: add messages to prefetch and drop the hash cache
Date: Tue, 15 Dec 2026 21:13:09 +0800
Message-ID: <20261215131309.2502977-1-yangyongpeng.storage@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213041622.GB2120@sol>
References: <20261213041622.GB2120@sol>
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

On Sat, 12 Dec 2026, Eric Biggers wrote:
> On Sun, Nov 22, 2026 at 01:19:35AM +0800, Yongpeng Yang wrote:
> > diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> > index 1e532c4251ae..17e98e85e416 100644
> > --- a/Documentation/admin-guide/device-mapper/verity.rst
> > +++ b/Documentation/admin-guide/device-mapper/verity.rst
> > @@ -353,6 +353,21 @@ Messages
> >      ``retain_bytes=<bytes> current_bytes=<bytes> buffers=<n>``, so the
> >      client's actual memory use can be watched through the message.
> >
> > +``prefetch_hash [<start> <count>]``
> > +    Start reading hash blocks into the cache; without arguments, the whole
> > +    hash area.  The read is asynchronous and is not limited by the retain
> > +    target, which only applies to eviction.  Not supported on devices
> > +    created with ``try_verify_in_tasklet`` (``-EOPNOTSUPP``), whose bufio
> > +    client cannot evict or wait for a buffer that is still being read.
> > +
> > +``drop_hash [<start> <count>]``
> > +    Drop hash blocks from the cache, keeping blocks that are in use or
> > +    dirty.  Not supported on devices created with ``try_verify_in_tasklet``
> > +    (``-EOPNOTSUPP``), whose bufio client cannot drop buffers.
> > +
> > +``prefetch_hash`` and ``drop_hash`` return ``-EBUSY`` while the device is
> > +suspended, since their I/O bypasses the suspended dm queue.
>
> Is there corresponding userspace code that will use these?  Your cover
> letter mentioned Android, but I'm not aware of any Android changes being
> submitted that use these.
>
> Also, Android turned on try_verify_in_tasklet by default in recent
> kernels since it improves performance, but as documented above that is
> incompatible with these.  So if even if someone were to customize AOSP
> to use this, they'd have to turn off the try_verify_in_tasklet
> optimization to use it.
>
> Note also that Android has long set prefetch_cluster=0, overriding the
> default of prefetch_cluster=262144.  In your tests, this may have made
> userspace-triggered prefetching seem more valuable than it would be with
> the default setting that prefetches more.  Meanwhile, the patch
> https://lore.kernel.org/dm-devel/20261207052524.8555-1-ebiggers@kernel.org/
> fixes one of the main problems with the default prefetch_cluster=262144.
> I am planning to consider returning it to the default.
>
> Anyway, I guess this is similar to fadvise() and madvise(), and it's
> plausible that userspace could do something useful with it.  So maybe
> it's worth offering.  But it does require an actual userspace stack, and
> the try_verify_in_tasklet tradeoff is a little problematic.
>
> - Eric

We plan to trigger prefetch and drop from userspace with the
existing "dmctl message" command, rather than through a change to
fs_mgr.  dmctl currently does not print the result of a message, and
I am submitting a patch to fix that:

https://android-review.googlesource.com/c/platform/system/fs/fs_mgr/+/4459328

I also tried issuing a whole-device prefetch as soon as each verity
device is created.  It made boot slower rather than faster: some
verity devices have large hash areas that are never used in full, so
reading the whole tree up front competes with boot I/O.  So a
whole-device prefetch at device creation is not the right use; the
caller decides when to prefetch and which range.

Thanks for the review,
Yongpeng

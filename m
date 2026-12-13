Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135384;
	b=yUKUvizFpphXn826iSJbUpKUOXtslgAZco1optxuokbX3wgxD2wmqvuI7aC+uK+a6QOb
	 jvNfA96t2vi4SwAQZKH9mX0zlPYI33akuv0zE8W8RFFDEANKeWSQTqPmYLqX04XvD70vQ
	 L2VjXv9mC8uilwg0uAysoN0Cn8Ks3otQ/BkYkE5OfSZEtq34e9pQYuI7wKUL4VgVMX+Xd
	 esZN1ub7hQENmrazDFGlQtkuFWM3jObnBABQpUCU+eOSyt42UnTTyFBNTKkze4wEsbOht
	 eHC+l4ntQSCldRgD1yVT/nFmdxiBZFixy+6yGX8EYDnQH1JHhtWjmM8JX2YRJGdPEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vPwhFnfex+VL164MZgDKVDO1LII9ZR6vDwhsrhE4kN4=;
	b=N6O5k0c4WlR0pJuZQ+ETxhUpF1f59nfM79wvgK31deJapkQqR1H+tIujqSfBxRN+pBr4
	 a/+FOeui5M4kffRjHgTTRBCf4IbVcdS5/Cb1Nlgs4srSgkogUQ5crPvXCgS8vnMwOLb2D
	 OLKySAct2WER/l768GgwjbHRcrmalsI6QCiQo4omun+oR0SrI6YNwH2OHpOGRg91TLGtT
	 VWxY81tEko3Hjam8hjJh2PfMTavaeJ5NTFp0eZKTLPgRzsmx+dULHK1FFIH2vW0REikkb
	 4bC6hE4ReVp3QfW1rwxzPrB+WzSnsmrVGceGdwC7TvWjZ8OFJDJ3LNFBQm/+d55146g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3zisH6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A66606A31D
	for <dm-devel@lists.linux.dev>; Sun, 13 Dec 2026 04:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3zisH6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808221F01562;
	Sun, 13 Dec 2026 04:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135383;
	bh=vPwhFnfex+VL164MZgDKVDO1LII9ZR6vDwhsrhE4kN4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q3zisH6AOBHC4ork5mEg51qnRQ215II3n8fj/dQuDX7tpVtm1ssU2y0EWZFYwH0Yu
	 kWCwjPFQ3uugUyukqEMYn0LrjMidrZSnGwoq9ZBzt9RyzQDKZFlakWAZ6Vg9B0k7O9
	 d6bqFmIOkIuskT46nknvh6uo6QInqYAFn9v1a6zcnFGuXNZVdV2BWY/fTvHyQu0ic+
	 Vk76rUEaX1r8RA0NbolMV/tZuO00D7aExmAcXBfap8tzAadq1Hd0pzeO6OFaSeSLWK
	 i4ey56aQgRAuq972u/ERkSv23ulPCzv+6VdUkzPtIqdtkMKLhPNkltpd7GKeP3XpNh
	 uya70VbcvUpRQ==
Date: Sat, 12 Dec 2026 20:16:22 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Yongpeng Yang <yangyongpeng.storage@gmail.com>
Cc: agk@redhat.com, bmarzins@redhat.com, mpatocka@redhat.com,
	snitzer@kernel.org, okozina@redhat.com, zkabelac@redhat.com,
	dm-devel@lists.linux.dev, yangyongpeng@xiaomi.com
Subject: Re: [PATCH v5 5/5] dm-verity: add messages to prefetch and drop the
 hash cache
Message-ID: <20261213041622.GB2120@sol>
References: <20261121171934.3847617-2-yangyongpeng.storage@gmail.com>
 <20261121171934.3847617-7-yangyongpeng.storage@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121171934.3847617-7-yangyongpeng.storage@gmail.com>

On Sun, Nov 22, 2026 at 01:19:35AM +0800, Yongpeng Yang wrote:
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 1e532c4251ae..17e98e85e416 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -353,6 +353,21 @@ Messages
>      ``retain_bytes=<bytes> current_bytes=<bytes> buffers=<n>``, so the
>      client's actual memory use can be watched through the message.
>  
> +``prefetch_hash [<start> <count>]``
> +    Start reading hash blocks into the cache; without arguments, the whole
> +    hash area.  The read is asynchronous and is not limited by the retain
> +    target, which only applies to eviction.  Not supported on devices
> +    created with ``try_verify_in_tasklet`` (``-EOPNOTSUPP``), whose bufio
> +    client cannot evict or wait for a buffer that is still being read.
> +
> +``drop_hash [<start> <count>]``
> +    Drop hash blocks from the cache, keeping blocks that are in use or
> +    dirty.  Not supported on devices created with ``try_verify_in_tasklet``
> +    (``-EOPNOTSUPP``), whose bufio client cannot drop buffers.
> +
> +``prefetch_hash`` and ``drop_hash`` return ``-EBUSY`` while the device is
> +suspended, since their I/O bypasses the suspended dm queue.

Is there corresponding userspace code that will use these?  Your cover
letter mentioned Android, but I'm not aware of any Android changes being
submitted that use these.

Also, Android turned on try_verify_in_tasklet by default in recent
kernels since it improves performance, but as documented above that is
incompatible with these.  So if even if someone were to customize AOSP
to use this, they'd have to turn off the try_verify_in_tasklet
optimization to use it.

Note also that Android has long set prefetch_cluster=0, overriding the
default of prefetch_cluster=262144.  In your tests, this may have made
userspace-triggered prefetching seem more valuable than it would be with
the default setting that prefetches more.  Meanwhile, the patch
https://lore.kernel.org/dm-devel/20261207052524.8555-1-ebiggers@kernel.org/
fixes one of the main problems with the default prefetch_cluster=262144.
I am planning to consider returning it to the default.

Anyway, I guess this is similar to fadvise() and madvise(), and it's
plausible that userspace could do something useful with it.  So maybe
it's worth offering.  But it does require an actual userspace stack, and
the try_verify_in_tasklet tradeoff is a little problematic.

- Eric

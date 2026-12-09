Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787704;
	b=nP3itr1WokhPzktN490YUWpJnIwRPmdA81jNryg4TF95u1+kiPvSsgwKyWPz7oCurVrE
	 gHd6xRAq3V3lQmDhhiyl+Y8jQCxnD35JecazOQsobLCIR01g2rPewwgV7K4UX6vjdnPZd
	 0JVGV5YugR0j9M10h0fvIfrWV3FpgYQIlFFi+8+ssQFkv9p4/5LRmWMmX1vRpOKv0j7Am
	 TqkE4EHpVj5AIetZuYTB9jRVrejH72IHkY06ZCrMh93qNmpI6JuZ0KxyINU8IQhDdzazo
	 NYINt+7yxnaE6+U0fDAs6y0kVR25Qg7E8rZY4hzgU+SGO1eO71lltyZD64PFAkUdrYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=32MAp7OK32ez7XARYZ8fSG4fUhSNVlEj+Epa0ZDJXqg=;
	b=UonHvLTXk4nO1sy6g+C9rCCGSEsKXQyP4mAGG3RH/hKE1aYv9WgQNEBCvtPrd2aB/tKh
	 WYuNY92e9UhPXRzP4S8+GPmOa7nPIgsm5HninIKuFYE1DJGUXR0jCjV01M//S5439ptLJ
	 nlOX6VDiXmcQloyWrSVCGzpr88+UvPia8Sj3VGWMRRkj8lqMB/eMFHMN92pH/bZ7vzyI/
	 YHqlefnkp4BeZcTy02/C4LWlq2nygi2mtrypguHB2phwR6IggrTlxA1KbruRPSASnzkMv
	 coQxTazU7BlvHfSHNJbrODmeAkW+X+XvZxfiNjzyEffqFYv7NlDYnBBmY0sqB/GODsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnOCILBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263AD606A31D;
	Wed,  9 Dec 2026 03:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnOCILBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6391A1F0092B;
	Wed,  9 Dec 2026 03:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787703;
	bh=32MAp7OK32ez7XARYZ8fSG4fUhSNVlEj+Epa0ZDJXqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dnOCILBGymMqc4UeXi6f2ZMeT16U9kBuWGdmk5q0Pwf/Gz1EKhiHMwL3WEgKRX04i
	 fcdjt6eu5ETjspvZZv9ltfZgobd3jvmWFBtJmkXZNlqxDY0xPnNuNmkkx9QYbwXwts
	 3gIckD6YYz88AplHFoDyYua1wW5/uhOdkT0pYLAjpzr+M4mtqyxXSuL9J6plkqD+ho
	 XYuWfQdb4t+liUuAsSbP6jmV5XzDJ/4KLhxj5wkgPtY/JMveuTHD+VlPgJpUl5X/5/
	 w/TJZml3GN4RJZCARv56tqjTle+P37J7Yi1J/P5eFOi0gnDFyO9lVSjIBSqYKTGpAu
	 nenU0kTpuWPEA==
Date: Tue, 8 Dec 2026 19:41:42 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Leonid Ravich <lravich@amazon.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Christoph Hellwig <hch@infradead.org>, linux-crypto@vger.kernel.org,
	dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	davem@davemloft.net, agk@redhat.com, snitzer@kernel.org,
	mpatocka@redhat.com, bmarzins@redhat.com
Subject: Re: [PATCH v6 0/6] crypto: skcipher - multi-data-unit request
 splitting
Message-ID: <20261209034142.GD2380@sol>
References: <20260924075846.28203-1-lravich@amazon.com>
 <ar9hjvFGLUKv3lEM@gondor.apana.org.au>
 <20261004095140.24161-1-lravich@amazon.com>
 <20261208205452.15733-1-lravich@amazon.com>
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
In-Reply-To: <20261208205452.15733-1-lravich@amazon.com>

On Tue, Dec 08, 2026 at 08:54:49PM +0000, Leonid Ravich wrote:
> Hi Herbert,
> 
> Gentle ping on the question below, since v7 depends on it.
> 
> On Sun, Oct 04, 2026 at 09:51:39AM +0000, Leonid Ravich wrote:
> > So the question for you is about scope rather than correctness: do
> > you want the interface to be "one IV per unit, ivsize * nunits bytes
> > at req->iv" so that it covers those modes too?  If so, v7 will do it
> > that way, with the single-unit fallback when the allocation fails.
> > If plain64 and essiv are enough for now, I would keep the counter
> > form from v6.
> 
> If you would rather I just go ahead with the IV array, say so and I
> will post v7 on that basis.
> 
> Thanks,
> Leonid

It's already been made very clear to you that without an upstream user
showing significant benefit, this patchset can go nowhere.  It doesn't
make sense to keep sending minor revisions.

And that benefit is going to be hard to come by, anyway.  Sure, this
design could make some of the AES-XTS hardware offload drivers faster
with dm-crypt (if it was actually implemented and tested with one, which
it hasn't been); however, most of them will still be much slower than
the CPU.  They are really that slow, sometimes as much as 2 orders of
magnitude slower: see the QCE numbers previously reported on the list.
This style of crypto acceleration is outdated and just does not work.

More productive avenues for optimization would be tuning the dm-crypt
work scheduling, e.g. via the already-supported workqueue configuration
options.  Or implementing inline encryption hardware, which works much
more efficiently as it goes directly on the I/O path.

You should also make sure you actually turned on the CPU-accelerated
crypto algorithms, as a lot of people still forget too...  (I've been
gradually fixing that by turning them on by default.  But if you e.g.
need the ARMv8 CE AES-XTS, that one hasn't been fixed quite yet; it's
still default-off via CONFIG_CRYPTO_AES_ARM64_CE_BLK.)

- Eric

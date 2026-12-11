Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989063;
	b=O2+dG1mg7R0pNTvW5EDX6NC4iRZzhJeDwrNCBq8Z/gkAMDd/2ZFtUw1keNbU3t1sx8QA
	 Jc7+BjD1d+ksq6z7+Fw9k2FNvlRl8CMS4h+0cIVo69XN/PJi+Fghu8MgEJ2jyBOUCvZjI
	 mCmzOS6IdbRT/vzZmnSleRFp6tsgTTQuraRV7suXeGhWbkDNGlLJGKohD6fs+e/CGVmVw
	 vo5zSWTGAxryLD5cvkBvGCGQ5i+oRjX3SeRUHVrzoOuAeQvk2y792/qc2G6kN4oCDKlLz
	 r3CW14Ak1TTIgErq7kSBgwkl1mjlwbebjTi3iV+BTu6kfsszQNKJKB4OvFoZyvscaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989063;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vKIGmSfZx+34niyNDJQH++tHTwIsdO5GFbzqq4BQ9As=;
	b=lL8XxG7WNKEBs7ujkXZIFQt1L9zY6RmTJjah2trKUisie2/atlkxoGSNnD0QsuEsXQGq
	 OWFO3TZ8Tucgcle/TArBJ+xO+hujHw0LrHz40jzEOt5XfiQLKwEk/IQMFZPVMqMX3HnWs
	 rIEhrhYt/WK+xMzxlKHluj4L/85x+e4a1WqnKHMJfpfkXu3KhFuiOmvKSgtpl/QcLYM3/
	 FVVP5zAwdjmWtuwFCa9Ze2H0nof8sUaJUJH4h05oBjEray2w6omC4H75/zTvHPY7uKnib
	 AiuNE4Pq1F5bu8nHPn3+P/pUxi1nOlByG4uz3MpEOl7mS+nDAnaddxLZRBt8VkTS/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQT8+LCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A9E26606A31A;
	Fri, 11 Dec 2026 11:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQT8+LCC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C7D631F0093B;
	Fri, 11 Dec 2026 11:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989063;
	bh=vKIGmSfZx+34niyNDJQH++tHTwIsdO5GFbzqq4BQ9As=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dQT8+LCCCIfmyxSOV3Xb24HwWpyGCbi3CVYwB/V2uEvTUW9glE+m3lMhAU72nfWtK
	 emxPh6zAtiuklURPUJJ1EnTw0YMBQz4tsoqkEtbd3duUJz+m4xAtSjht51023g24to
	 qaA4NfZnF8V8Q16XoP8BZjSHgik19OylSFconzVcUYRT8zwS0He4ql4BM8NcwuBisz
	 jmkTGwmwzlx8a4Lxr/YfdFTutVrMozfF0M6vpa7pi4H5iTR4L5d73XyKAmd52RH5qb
	 an/6AEne3A3RLWl1gDaUTkEfq7QcoJ+MV6/aeIqmxJNY3sAxbm63XOSTU8POCh1AV1
	 3/qdFw+kT8L5Q==
Date: Fri, 11 Dec 2026 13:37:39 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: keyrings@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/17] KEYS: trusted: asymmetric keys
Message-ID: <axvgg1S6iTzrrlCZ@kernel.org>
References: <20261127055602.2357884-1-jarkko@kernel.org>
 <axs6QXVIPI0ufxoC@kernel.org>
 <20261211023912.GB2514083@google.com>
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
In-Reply-To: <20261211023912.GB2514083@google.com>

On Fri, Dec 11, 2026 at 02:39:12AM +0000, Eric Biggers wrote:
> On Fri, Dec 11, 2026 at 01:48:17AM +0200, Jarkko Sakkinen wrote:
> > Eric, I can send the PKEY patch separately, if you want.
> 
> Yes, please do.  Enabling features like kernel module signing should not
> bring in the unrelated KEYCTL_PKEY* UAPIs by default.

Ok, thanks, will do (eventually).

> 
> Thanks,
> 
> - Eric

Br, Jarkko

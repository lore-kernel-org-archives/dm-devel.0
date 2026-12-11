Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956755;
	b=jJrVya4pRSuNPZVU8dgzoYXPXGI83VDyGmG2qlzuIgPVRxD9yO5GjaYLSEYVQCDH7xdO
	 OzPtcC3LAYB+6PuVtJQAiCMf4ZgItVENLzDgD1toYyJzmUzGthlFpqDQIX6SR2MNiwR+f
	 rDxtL9ENwcnn0X1BEYQaSMgPH2+A9dFLYEGb5QLatGYiko3X8ewdlRTqZTfk6+sm/82kP
	 HcWNteJ0vdTr8MlFSyO8v/gjJtIUwlxfZ4u01Zl1SYTV5sw5iqUu2jw9GD3+xhKFlZwqq
	 MIyf4Z5ehVzKY4lH0muZhvqfJZASjdpgn4G6tgSUh1/+NuGiqDHpeDt0h96fHhUXKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3HSPYoTYUIVRxUWocyJivkGz3hJAKki2nq9aB8tGJe8=;
	b=sUEQCPviaZAh51TF0qXS4xfOHxlrkmploFJNVRlcKO5w4y6eM8H5PIYlov8uWciNiHDn
	 UfK/qnKOBVSCx9k1Pf86/aabqf1JJpK+UNCgh9BnZV+XcQKL+p52koUxi2GCtgyvd0UZd
	 /AWhSsPGEvSR0/CMDOc5pEtr/W98ZjZGYLH9Twnq/ssrDkxYVh3Titc15Q2tqrrwYjvCz
	 Iv8E4Q33mFy7/zGFYq4gBWq+Yjt4XRQCdRvg6uMqJWPbVtWbJphXtu8925Rx++hBNatNh
	 oEcCyXQdxlCLFUkJgijp0kzaz87WtDxpUvkKlj3sjjKJrpnLnjp+t1yOFuAjzJw/TgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG6EfSyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF02606A31A;
	Fri, 11 Dec 2026 02:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG6EfSyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37401F0092B;
	Fri, 11 Dec 2026 02:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956755;
	bh=3HSPYoTYUIVRxUWocyJivkGz3hJAKki2nq9aB8tGJe8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PG6EfSyPCxXrzsnRgRy2X7ghHAAHp52n9oGUBzal+2AsvLxq1OZ3h+EFQ0SVqTnm4
	 vtA3y6+NDtJtJX2gBdgKPGRkKHfPk/A/zZqOlJqLZREtvYLW/mSFYsLASEqH7SB6IJ
	 MudOxhVDEhhD+niQhbKpqtArtAtyscGNBKUBBm4ne13Q5XsK1JGczAoyt+GzwgJD8H
	 I2KWwNK/K2Xdm2N/O99JuzTWdc7Jzjv7CcAayrglNWkNxd2xTG7jWK0hp5rEL94BY/
	 5pR/ar11OBdKo1+jvtHuXMm8zPzBu+2jd3e0fkdBgRJ7z5yE5+tIYcFXGOzsulAV5B
	 u5QdcaXNQAXYQ==
Date: Fri, 11 Dec 2026 02:39:12 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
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
Message-ID: <20261211023912.GB2514083@google.com>
References: <20261127055602.2357884-1-jarkko@kernel.org>
 <axs6QXVIPI0ufxoC@kernel.org>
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
In-Reply-To: <axs6QXVIPI0ufxoC@kernel.org>

On Fri, Dec 11, 2026 at 01:48:17AM +0200, Jarkko Sakkinen wrote:
> Eric, I can send the PKEY patch separately, if you want.

Yes, please do.  Enabling features like kernel module signing should not
bring in the unrelated KEYCTL_PKEY* UAPIs by default.

Thanks,

- Eric

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280190;
	b=Gms+/xkFgg+2132121xSRoBEYrtx4cR+SlmwOUl1GwEClJ7on1e5c4vSufi6rQbiW+4C
	 KoUdZuqbxrd0oHu2iDNPTkZ+nNV0pX4dGRMQaOtWuYhkgOiv129+X+ILf2FuAWnpw5Ui6
	 KrBSfbm0zcyNT73zxwS6qNZPNY07BuIrCxwAIeE6i+GGzsFFjN4LsnAQH+abGuRQqaZS9
	 EblXBZTFrMdNvu85+Jb7i2hOmEKAe61zccAqTx5is011a0ZYqlm5oQHh+nQHcT8Bvkl0c
	 b+0UtwztniLhFHn1GrS3bTJNgePrCqOaADk/44bXmN/E9KyRd9XhFklCq4eiZxbU0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280190;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lvx9Ke5M/0tmzFX5zHiD7PhnsCV7TKsqi9AMuGNkLOU=;
	b=rWqzdyZdqnFsLmdiqqjatW96GrOnB4Bk5pDeHdZgd+PZXVEE9/1N8lxqQMYS1R+0EFu1
	 aMsG4BaPgSW1wGrZ0/gKGwPH6sEwT6erAMTwIsN2KJ2zvt6XUk6zesNFS5bBLFoYjgUMG
	 NNvn4fYhJjti3CNDXiiONy23bXdwVCJku92lXEA0RtDenc3i9kZhYp61IxjYGVVP0d/p3
	 gtq9Q+PF5DjkzzIZU3lTdnF3r0QTRdKptjmOBrLBhrnsDo0CaePIf5FWjQ5hkBnk8jJ0v
	 e7oombL5LaQKXTLyNT6n0sQbVWMtcKyaR2Kdps+9Y6xnSeJYzB796GGUrNTlXG34HDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UST6xcVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5367F606A336;
	Thu,  3 Dec 2026 06:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UST6xcVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336721F00898;
	Thu,  3 Dec 2026 06:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280190;
	bh=lvx9Ke5M/0tmzFX5zHiD7PhnsCV7TKsqi9AMuGNkLOU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UST6xcVqGaA6yGtVWHlBOTlr0hmoXSDyBagj7JoysSrGERojhtibSp6JUkA5qraNn
	 1eml88QW3FMJy688X3Ie2o+zuUVIIXTPPwRkZw7YpT29epDqb7jw1xTMZj0K11fvJz
	 SOQoTY2DopEwI992yr02uy1OA3zrLsWi0YAhwxQP4RWlywZ+rnBjEYyX9RdZXyJSIx
	 YRCCmbz9LvpF2W9pvFVI+CcTPAwFOgbOEHfvyAjRSLEiA9j2sUdd0pdvPnjEpy3VIl
	 3HQV0YiSAeH0cErug59kqIzSmK976vcXSbiwKP7UzSErTB0gkuUZSU+gmIYWaZRN1g
	 3+d1ao730k8fA==
Message-ID: <2d4d87f3-cf8c-4e5e-9aeb-2fe9befa5029@kernel.org>
Date: Thu, 3 Dec 2026 15:43:05 +0900
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dm zoned: tidy up the variables in
 dmz_lookup_secondary_sb()
To: Yingjie Wang <x-professor@outlook.com>,
 Mikulas Patocka <mpatocka@redhat.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261202163146.843368-1-x-professor@outlook.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261202163146.843368-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/03 1:31, Yingjie Wang wrote:
> Declare i together with nr_zones, and set nr_zones with an if statement
> after the declarations instead of a conditional expression in its
> initializer.
> 
> No functional change.
> 
> Suggested-by: Damien Le Moal <dlemoal@kernel.org>
> Link: https://lore.kernel.org/dm-devel/17f0e9c6-856b-4814-81c0-388743e0fd58@kernel.org/
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>


Looks much better.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

And yes, squashing this in the original patch is OK I think.

-- 
Damien Le Moal
Western Digital Research

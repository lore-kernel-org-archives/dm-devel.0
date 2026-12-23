Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058615;
	b=jeZNMfZNrXDCAAkMu0m2L8AaCdIoK9ft9POFXDHZcBZLywKZuh5WNEdcDoQSAizXCl0E
	 srnKF1qIkJVmhLmE7RJ2/+Qx+hCd2RI1M+xsxuSWJMEjBQ7GAB9Y/sMBM1+5YQ/QcJ3Jk
	 6i6tQwcossiQttEysabxAYfPIjEqYCXbMjK7qZLtik3g7LOCT2WzpZxZX9o0RkhImuJYM
	 t7WGvyXTXQO0PYsti2Kr9N2Ah4Xj8r5vp7gLyrAsVGtwsbmOpHFoVw16ybG8OsjXrcu6i
	 J8NBEiBudGTDXo306boTt6nOB66yqxM8wFNLiVAO6OGVCxWaWSwsOIifwpRHc+W8a0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058615;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=wIifDM78e0RvJb5mur1MNnYYwSRdzHDxhaky3OGn3aE=;
	b=llSwEk2wgXOAU8rCplDpfAHT5pnNvbzqXnU2mfCdy92CoRp73uGJENqD+mAAEsjA0wRf
	 sXnq7FVQFQ3EONP5KvMH6KKSY/jDtLFFp1VqwWnvDLZ0d64ggiqVFHKh3JV3y4SxczlLi
	 ZaRzM1nXYw75jNIbdx0FMlv5cQbFwc4ManmQlV4Fkbug+6MnNf41xIvnmmxC8nj/Xw0tW
	 hA9Ay/p/TFTj0QThS3bHmFiJqwc1RBGUI/eBC96Yk1Q900y3t3A/CgNqBlafQqG2mUV7N
	 KZHqYedwpp/45bUoqIj/EVhguJ8UbmMANVhDDs0KW6aD67aig5EBOrZuS/AJGp0DB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fakm5u/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EC8606A31A
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 20:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fakm5u/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45FDC1F000D9;
	Wed, 23 Dec 2026 20:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058615;
	bh=wIifDM78e0RvJb5mur1MNnYYwSRdzHDxhaky3OGn3aE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Fakm5u/8bRCxEznGvQlU5DX3At58lerXybr5yOqNqelFD+MDVyFqwnalm+Z7RvBIY
	 kVwhfVTt6ZV2Go+Qgz/+VqinEroZyjl7G43uxtp2JLW9rfS9PhZ67x0pWv81vlwkPU
	 69/LUxpjFFjJddJP9wdUgNj3Kii0r2Fu6M3N/hA8hmBasMSASXoD5tSHzyfKRugV6Z
	 6N+T4K1/b8Jxyc2M8mpQgW+Onw3hA/qIwPIIZvSd6PwY9vSSstpvWMULPORaKv80I8
	 MlVfnK8DcCL9fGg4Udgo3ulxKM5/fu+dlODzX4pndDcqNJii9Z39XCEEw5CyURv3ow
	 CoN4OJGAwBFnQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 20DDA3808236;
	Wed, 23 Dec 2026 20:43:35 +0000 (UTC)
Subject: Re: [git pull] device mapper changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <8f13d2f5-6725-7a50-a4b2-0b2e38ce9801@redhat.com>
References: <8f13d2f5-6725-7a50-a4b2-0b2e38ce9801@redhat.com>
X-PR-Tracked-List-Id: <dm-devel.lists.linux.dev>
X-PR-Tracked-Message-Id: <8f13d2f5-6725-7a50-a4b2-0b2e38ce9801@redhat.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/device-mapper/linux-dm.git tags/for-7.5/dm-changes
X-PR-Tracked-Commit-Id: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d57ff99adca9850c2675bd5606d874c04f51608d
Message-Id: <179805861371.1966832.16628148817372677044.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 20:43:33 +0000
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Alasdair Kergon <agk@redhat.com>, Alexander Ivanov <alexander.ivanov@virtuozzo.com>, Anvik Loitongbam <permissiontogallop@gmail.com>, Baek Kyu Kim <pocj8ur4in@gmail.com>, Ben Cressey <ben@cressey.dev>, Benjamin Marzinski <bmarzins@redhat.com>, Daejun Park <daejun7.park@samsung.com>, "Denis V. Lunev" <den@openvz.org>, Genjian Zhang <zhanggenjian@kylinos.cn>, Hristos Nenkov <nenkov2004@gmail.com>, Chris Wiseman <chriswiseman@google.com>, Jake Joyner <jake@jakejoyner.com>, Kyrylo Biryuk <illofspeed@gmail.com>, Louis Thiery <thiery.louis@gmail.com>, Mike Snitzer <snitzer@kernel.org>, Ming-Hung Tsai <mtsai@redhat.com>, Qiliang Yuan <qiliang.yuan@linux.dev>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, Ruiqiang Hao <haoruiqiang@kaihong.com>, Sarthak Kukreti <sarthakkukreti@google.com>, Shuai Liu <847807867@qq.com>, tongzhiwei <tongzhiwei@cmss.chinamobile.com>, Vasiliy Kovalev <kovalev@altlinux.org>, Wesley Atwell <atwellwea@gmail.com>, Yan
 g Luohan <ylh440104@gmail.com>, Yingjie Wang <x-professor@outlook.com>, dm-devel@lists.linux.dev
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 18:58:58 +0100 (CET):

> git://git.kernel.org/pub/scm/linux/kernel/git/device-mapper/linux-dm.git tags/for-7.5/dm-changes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d57ff99adca9850c2675bd5606d874c04f51608d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
